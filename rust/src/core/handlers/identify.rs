use crate::core::antenna_behavior::ANTENNA_PROTOCOL;
use crate::core::antenna_engine::AntennaEngine;
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::utils::net_utils::{is_relayed, is_supported_protocol, is_wan};
use libp2p::identify::Event;
use libp2p::multiaddr::Protocol;
use libp2p::{kad, relay};

impl AntennaEngine {
    pub(crate) fn handle_identify(&mut self, event: Event) {
        match event {
            Event::Received { peer_id, info, .. } => {
                let is_antenna = info
                    .protocols
                    .iter()
                    .any(|p| p.as_ref() == ANTENNA_PROTOCOL);
                // Must be checked before registering the peer, which confirms the candidate.
                let was_dht_candidate = AntennaPeers::remove_dht_candidate(&peer_id);

                if is_antenna {
                    tracing::debug!("adding antenna peer={}", peer_id);
                    AntennaPeers::add_peer(peer_id);
                    // The connection may predate the confirmation, so tell the app how we reach it.
                    self.report_peer_status(&peer_id);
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
                        AntennaPeers::add_relay_candidate(peer_id, addr);
                        self.ensure_reservation();
                    }
                }

                let speaks_kad = info.protocols.contains(&kad::PROTOCOL_NAME);

                // Peer found through the DHT: now we know if we should talk to it.
                if was_dht_candidate {
                    if is_antenna {
                        self.request_peer_info_after_discovery(&peer_id);
                    } else if !speaks_kad {
                        tracing::debug!(
                            "DHT provider is not an antenna peer, disconnecting peer={}, agent={}",
                            peer_id,
                            info.agent_version
                        );
                        let _ = self.swarm.disconnect_peer_id(peer_id);
                        return;
                    }
                }
                if speaks_kad || is_antenna {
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
}
