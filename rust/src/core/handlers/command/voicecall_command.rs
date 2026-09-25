use libp2p::Multiaddr;
use libp2p_identity::PeerId;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;

impl AntennaEngine {
    pub(super) fn handle_command_calloffer(&mut self, target_peer_id: &String, target_multiaddr: &String) {
        let (Ok(peer_id), Ok(multiaddr)) =
            (target_peer_id.parse::<PeerId>(), target_multiaddr.parse::<Multiaddr>())
        else {
            self.event_sink.emit(AntennaDomainEvent::Text(format!(
                "StartCall: invalid peer_id or address ({target_peer_id}, {target_multiaddr})"
            )));
            return;
        };
        
        self.event_sink.emit(AntennaDomainEvent::Text(format!(
            "Dial vers peer: {}",
            target_peer_id
        )));
        
        let req = AntennaSignalingRequest::CallInvite {
            peer_id: self.swarm.local_peer_id().to_string(),
        };
        
        self.send_swarm_request(
            req,
            &peer_id,
            &multiaddr,
        );
    }

    pub(super) fn end_call(&self, peer_id: &String) {
        todo!()
    }
}
