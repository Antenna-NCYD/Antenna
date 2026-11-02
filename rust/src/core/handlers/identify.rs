use crate::core::antenna_behavior::ANTENNA_PROTOCOL;
use crate::core::antenna_engine::AntennaEngine;
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::utils::net_utils::{is_supported_protocol, is_wan};
use libp2p::identify::Event;
use libp2p::kad;

impl AntennaEngine {
    pub(crate) fn handle_identify(&mut self, event: Event) {
        match event {
            Event::Received { peer_id, info, .. } => {
                let is_antenna = info
                    .protocols
                    .iter()
                    .any(|p| p.as_ref() == ANTENNA_PROTOCOL);
                if is_antenna {
                    AntennaPeers::add_peer_for(peer_id);
                }

                let speaks_kad = info.protocols.contains(&kad::PROTOCOL_NAME);

                if speaks_kad || is_antenna {
                    for addr in info.listen_addrs {
                        if is_wan(&addr) && is_supported_protocol(&addr) {
                            tracing::debug!("adding kad address peer={}, addr={}, agent={}", peer_id, addr, info.agent_version);
                            self.swarm
                                .behaviour_mut()
                                .kademlia
                                .add_address(&peer_id, addr);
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
