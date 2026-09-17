use libp2p::mdns::Event;
use crate::core::antenna_engine::{AntennaEngine};
use crate::api::antenna_domain_event::AntennaDomainEvent;

impl AntennaEngine {
    pub(crate) fn handle_mdns(&mut self, event: Event) {
        match event {
            Event::Discovered(list) => {
                for (peer_id, multiaddr) in list {
                    let _ = self.event_sink.handle_event(AntennaDomainEvent::Text(format!("mDNS découvre: {multiaddr}")));
                    let _ = self.event_sink.handle_event(AntennaDomainEvent::PeerDiscovered {
                        peer_id: peer_id.to_string(),
                        address: multiaddr.to_string()
                    });
                    self.swarm.add_peer_address(peer_id, multiaddr.clone());
                }
            }
            Event::Expired(_) => {}
        }
    }
}