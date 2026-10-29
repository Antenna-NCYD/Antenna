use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use libp2p::{mdns::Event, Multiaddr, PeerId};
use std::collections::HashSet;

impl AntennaEngine {
    pub(crate) fn handle_mdns(&mut self, event: Event) {
        // TODO : maybe rename variable to `is_local_discovery_ignored`
        // It would be more explicit, because mdns is still doing its job.
        // TODO : Add comment to structure's variable, explaining that there's no way to actually disable mdns without rebuilding the swarm. Which is why we use the variable.
        if !self.is_local_discovery_enabled() { return; }
        match event {
            Event::Discovered(list) => {
                for peer_id in Self::unique_peers(&list) {
                    let new_addrs = list.iter().filter(|(id, _)| *id == peer_id).count();
                    if self.mdns_addr_count(&peer_id) == new_addrs {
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
                        self.event_sink.emit(AntennaDomainEvent::PeerExpired {
                            peer_id: peer_id.to_string(),
                        });
                    }
                }
            }
        }
    }

    fn mdns_addr_count(&self, peer_id: &PeerId) -> usize {
        self.swarm
            .behaviour()
            .mdns
            .discovered_nodes()
            .filter(|id| *id == peer_id)
            .count()
    }

    fn unique_peers(list: &[(PeerId, Multiaddr)]) -> HashSet<PeerId> {
        list.iter().map(|(id, _)| *id).collect()
    }
}
