use libp2p::{kad, PeerId};
use libp2p::kad::Event;
use tracing::log;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::utils::dht_utils::{dht_key};

impl AntennaEngine {
    pub(crate) fn handle_kademlia(&mut self, event: kad::Event) {
        match event {
            Event::InboundRequest { .. } => {}
            Event::OutboundQueryProgressed { .. } => {}
            Event::RoutingUpdated { peer, is_new_peer, .. } => {
                // Event received after successfully dialed to ipfs server.
                if !self.is_bootstrapped {
                    self.is_bootstrapped = true;
                    let _ = self.swarm.behaviour_mut().kademlia.bootstrap();
                    self.publish_providers();
                    // TODO : break?
                }

                if is_new_peer {
                    let _ = self
                        .swarm
                        .behaviour_mut()
                        .signaling
                        .send_request(&peer, AntennaSignalingRequest::AskPeerInfo);
                }
            }
            Event::UnroutablePeer { .. } => {}
            Event::RoutablePeer { .. } => {}
            Event::PendingRoutablePeer { .. } => {}
            Event::ModeChanged { .. } => {}
        }
    }

    /// Publishes providers to the DHT.
    /// We send some of the peer's information, so it's possible for others to fetch it.
    fn publish_providers(&mut self) {
        if !self.is_bootstrapped {
            return;
        }

        let Some(profile_info) = &self.profile.peer_info() else { return };
        let local_peer_id = self.swarm.local_peer_id().to_string();
        let kad = &mut self.swarm.behaviour_mut().kademlia;

        let keys = [
            dht_key("peer", &local_peer_id),
            dht_key("all", "antenna")
        ];

        for key in keys {
            if let Err(err) = kad.start_providing(key) {
                log::error!("Failed to publish provider: {}", err);
            }
        }
    }
}
