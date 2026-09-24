use libp2p::Multiaddr;
use libp2p::multiaddr::Protocol;
use libp2p::swarm::dial_opts;
use libp2p_identity::PeerId;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;

impl AntennaEngine {
    pub(super) fn handle_command_calloffer(&mut self, target_peer_id: &PeerId, target_multiaddr: Multiaddr) {
        self.event_sink.emit(AntennaDomainEvent::Text(format!(
            "Dial vers peer: {}",
            target_peer_id
        )));
        
        let req = AntennaSignalingRequest::CallInvite {
            peer_id: self.swarm.local_peer_id().to_string(),
        };
        
        self.send_swarm_request(
            req,
            target_peer_id,
            target_multiaddr,
        );
    }
}
