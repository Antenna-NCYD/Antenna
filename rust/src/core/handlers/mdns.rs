use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use libp2p::{mdns::Event, Multiaddr, PeerId};
use std::collections::HashSet;

impl AntennaEngine {
    pub(crate) fn handle_mdns(&mut self, event: Event) {
        match event {
            Event::Discovered(list) => {
                for peer_id in Self::unique_peers(&list) {
                    if AntennaPeers::is_antenna_peer(&peer_id) {
                        continue;
                    }
                    tracing::info!(peer = %peer_id, "peer discovered via mdns");
                    AntennaPeers::add_peer(peer_id); // Moves it there
                    self.request_peer_info_after_discovery(&peer_id); // still have ref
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
            mdns.discovered_nodes().filter(|id| *id == peer_id).count()
        } else {
            0
        }
    }

    fn unique_peers(list: &[(PeerId, Multiaddr)]) -> HashSet<PeerId> {
        list.iter().map(|(id, _)| *id).collect()
    }
}
