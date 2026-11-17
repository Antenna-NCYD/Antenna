use crate::core::antenna_behavior::ANTENNA_PROTOCOL;
use crate::core::antenna_engine::AntennaEngine;
use crate::utils::net_utils::{is_not_localhost, is_relayed, is_supported_protocol, is_wan};
use libp2p::identify::Event;
use libp2p::multiaddr::Protocol;
use libp2p::swarm::dial_opts::{DialOpts, PeerCondition};
use libp2p::{kad, relay, Multiaddr, PeerId};

impl AntennaEngine {
    pub(crate) fn handle_identify(&mut self, event: Event) {
        match event {
            Event::Received { peer_id, info, .. } => {
                let is_antenna = info
                    .protocols
                    .iter()
                    .any(|p| p.as_ref() == ANTENNA_PROTOCOL);
                // Must be checked before registering the peer, which confirms the candidate.
                let is_discovery_candidate = self.peers.remove_discovery_candidate(&peer_id);

                if is_antenna {
                    let is_new_antenna_peer = !self.peers.is_antenna_peer(&peer_id);
                    if is_new_antenna_peer && !is_discovery_candidate {
                        self.dial_back_for_direct_connection(peer_id, &info.listen_addrs);
                    }

                    if is_new_antenna_peer {
                        tracing::debug!(peer = %peer_id, "antenna peer discovered");
                    }
                    self.peers.add_antenna_peer(peer_id);
                    self.report_peer_status(&peer_id);
                    self.keep_antenna_peer_alive(&peer_id);
                }

                // Any peer offering the relay service can hold our reservation.
                // Public IPFS nodes usually do.
                if info.protocols.contains(&relay::HOP_PROTOCOL_NAME) {
                    let relay_addr = info
                        .listen_addrs
                        .iter()
                        .find(|a| is_wan(a) && is_supported_protocol(a) && !is_relayed(a))
                        .cloned();
                    if let Some(addr) = relay_addr {
                        let addr = match addr.iter().last() {
                            Some(Protocol::P2p(_)) => addr,
                            _ => addr.with(Protocol::P2p(peer_id)),
                        };
                        self.peers.add_relay_candidate(peer_id, addr);
                        self.ensure_reservation();
                    }
                }

                let speaks_kad = info.protocols.contains(&kad::PROTOCOL_NAME);

                if !speaks_kad {
                    if is_antenna {
                        self.request_peer_profile(&peer_id)
                    } else if is_discovery_candidate {
                        tracing::debug!(
                            "DHT provider is not an antenna peer, disconnecting peer={}, agent={}",
                            peer_id,
                            info.agent_version
                        );
                        if self.swarm.disconnect_peer_id(peer_id).is_err() {
                            tracing::debug!(peer = %peer_id, "peer already disconnected");
                        }
                        return;
                    }
                }
                if speaks_kad && self.is_external_discovery_enabled() {
                    for addr in info.listen_addrs {
                        if is_wan(&addr) && is_supported_protocol(&addr) {
                            tracing::debug!(
                                "adding kad address peer={}, addr={}, agent={}",
                                peer_id,
                                addr,
                                info.agent_version
                            );
                            if let Some(kademlia) = self.swarm.behaviour_mut().kademlia.as_mut() {
                                kademlia.add_address(&peer_id, addr);
                            }
                        }
                    }
                }
            }
            Event::Sent { .. } => {}
            Event::Pushed { .. } => {}
            Event::Error { peer_id, error, .. } => {
                tracing::debug!(peer = %peer_id, %error, "identify failed")
            }
        }
    }

    fn dial_back_for_direct_connection(&mut self, peer_id: PeerId, listen_addrs: &[Multiaddr]) {
        if self.peers.has_direct_connection(&peer_id) {
            return;
        }
        let addresses: Vec<Multiaddr> = listen_addrs
            .iter()
            .filter(|addr| {
                is_not_localhost(addr) && is_supported_protocol(addr) && !is_relayed(addr)
            })
            .cloned()
            .collect();
        if addresses.is_empty() {
            return;
        }

        self.peers.add_discovery_candidate(peer_id);
        let opts = DialOpts::peer_id(peer_id)
            .addresses(addresses)
            .condition(PeerCondition::Always)
            .build();
        if let Err(err) = self.swarm.dial(opts) {
            tracing::debug!(peer = %peer_id, %err, "dial back failed");
            self.peers.remove_discovery_candidate(&peer_id);
        }
    }
}
