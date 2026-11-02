use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use libp2p::{mdns::Event, Multiaddr, PeerId};
use std::collections::HashSet;

impl AntennaEngine {
    pub(crate) fn handle_mdns(&mut self, event: Event) {
        match event {
            Event::Discovered(list) => {
                for peer_id in Self::unique_peers(&list) {
                    let new_addrs = list.iter().filter(|(id, _)| *id == peer_id).count();
                    if self.mdns_addr_count(&peer_id) == new_addrs {
                        tracing::info!(peer = %peer_id, "peer discovered");
                        self.event_sink.emit(AntennaDomainEvent::PeerDiscovered {
                            peer_id: peer_id.to_string(),
                        });

                        let _ = self
                            .swarm
                            .behaviour_mut()
                            .signaling
                            .send_request(&peer_id, AntennaSignalingRequest::AskPeerInfo);
                    }
                }
            }

            Event::Expired(list) => {
                for peer_id in Self::unique_peers(&list) {
                    if self.mdns_addr_count(&peer_id) == 0 {
                        tracing::info!(peer = %peer_id, "peer expired");
                        self.event_sink.emit(AntennaDomainEvent::PeerExpired {
                            peer_id: peer_id.to_string(),
                        });
                    }
                }
            }
        }
    }

    fn mdns_addr_count(&self, peer_id: &PeerId) -> usize {
        if let Some(mdns) = &self.swarm.behaviour().mdns.as_ref() {
            mdns.discovered_nodes()
                .filter(|id| *id == peer_id)
                .count()
        }
        else { 
            0 
        }
        
    }

    fn unique_peers(list: &[(PeerId, Multiaddr)]) -> HashSet<PeerId> {
        list.iter().map(|(id, _)| *id).collect()
    }
}
