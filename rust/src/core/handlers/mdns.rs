use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use libp2p::mdns::Event;

impl AntennaEngine {
    pub(crate) fn handle_mdns(&mut self, event: Event) {
        match event {
            Event::Discovered(list) => {
                for (peer_id, multiaddr) in list {
                    self.swarm.add_peer_address(peer_id, multiaddr.clone());

                    // Text for debugging
                    self.event_sink.emit(AntennaDomainEvent::Text(format!(
                        "mDNS découvre: {multiaddr}"
                    )));
                }
            }
            Event::Expired(list) => {
                for (peer_id, multiaddr) in list {
                    let Some(discovered_peer) = self.discovered_peers.get_mut(&peer_id) else {
                        continue;
                    };

                    discovered_peer.multiaddrs.remove(&multiaddr);

                    if discovered_peer.multiaddrs.is_empty() {
                        self.discovered_peers.remove(&peer_id);
                        self.event_sink.emit(AntennaDomainEvent::PeerExpired {
                            peer_id: peer_id.to_string(),
                        });
                    } else {
                        self.event_sink
                            .emit(AntennaDomainEvent::PeerExpireMultiaddr {
                                peer_id: peer_id.to_string(),
                                multiaddr: multiaddr.to_string(),
                            });
                    }
                }
            }
        }
    }
}
