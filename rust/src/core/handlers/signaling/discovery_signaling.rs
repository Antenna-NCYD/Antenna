use libp2p::request_response::{ResponseChannel};
use libp2p_identity::PeerId;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_response::AntennaSignalingResponse;

impl AntennaEngine {
    pub(super) fn handle_discovery_sendpeerinfo(&mut self, channel: ResponseChannel<AntennaSignalingResponse>) {
        // TODO : Get peer profile info and send it. For now, temp value.
        // TODO : One day, should be able to tell if they already acquainted themselves before (are friends, friend of a friend, etc)
        let res = AntennaSignalingResponse::PeerInfo { 
            peer_id: self.swarm.local_peer_id().to_string(), 
            name: "Maurice".to_string() 
        };
        let _ = self.swarm.behaviour_mut().signaling.send_response(channel, res);
    }

    pub(super) fn handle_discovery_receive_peer_info(&mut self, peer_id: String, name: String) {
        let Ok(id) = peer_id.parse::<PeerId>()
        else {
            self.event_sink.emit(AntennaDomainEvent::Text(format!("Invalid peer ID: {peer_id}")));
            return;
        };

        // Send info to UI
        self.event_sink.emit(AntennaDomainEvent::PeerInfoAcquired {
            peer_id,
            name: name.clone(),
        });

        // Save info locally
        let discovered_peer = self.discovered_peers.get_mut(&id).unwrap();
        discovered_peer.name = name;
    }
}