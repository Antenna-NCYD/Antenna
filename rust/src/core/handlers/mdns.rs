use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use libp2p::mdns::Event;
use crate::data::antenna_request::AntennaSignalingRequest;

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

                    // Sent to client, initial (minimal) information to flutter before asking
                    // more info to peer
                    self.event_sink.emit(AntennaDomainEvent::PeerDiscovered {
                        peer_id: peer_id.to_string(),
                        address: multiaddr.to_string(),
                    });

                    // Ask peer for more information about itself
                    let req = AntennaSignalingRequest::AskPeerInfo;
                    self.send_swarm_request(req, &peer_id, multiaddr);
                }
            }
            Event::Expired(_) => {}
        }
    }
}
