use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use libp2p_identity::PeerId;

impl AntennaEngine {
    pub(super) fn handle_command_send_call_offer(&mut self, target_peer_id: &String) {
        let Ok(peer_id) = target_peer_id.parse::<PeerId>() else {
            // TODO : Devrait plutôt le logger
            self.event_sink.emit(AntennaDomainEvent::Text(format!(
                "StartCall: invalid peer_id ({target_peer_id})"
            )));
            return;
        };

        self.event_sink.emit(AntennaDomainEvent::CallingPeer {
            peer_id: target_peer_id.to_string(),
        });

        let req = AntennaSignalingRequest::CallOffer;

        let _ = self
            .swarm
            .behaviour_mut()
            .signaling
            .send_request(&peer_id, req);
    }

    pub(super) fn handle_command_accept_call(&mut self, target_peer_id: &String) {
        let req = AntennaSignalingRequest::CallAccepted;
        self.send_request(target_peer_id, req);
    }

    pub(super) fn handle_command_cancel_call(&mut self, target_peer_id: &String) {
        let req = AntennaSignalingRequest::CallCanceled;
        self.send_request(target_peer_id, req);
    }

    pub(super) fn handle_command_refuse_call(&mut self, target_peer_id: &String) {
        let req = AntennaSignalingRequest::CallRefused;
        self.send_request(target_peer_id, req);
    }

    fn send_request(&mut self, target_peer_id: &String, req: AntennaSignalingRequest) {
        let Ok(peer_id) = target_peer_id.parse::<PeerId>() else {
            self.event_sink.emit(AntennaDomainEvent::Text(format!(
                "invalid peer_id ({target_peer_id})"
            )));
            return;
        };
        let _ = self
            .swarm
            .behaviour_mut()
            .signaling
            .send_request(&peer_id, req);
    }

    pub(super) fn handle_command_end_call(&mut self, target_peer_id: &String) {
        let req = AntennaSignalingRequest::CallEnded;
        self.send_request(target_peer_id, req);

        self.event_sink.emit(AntennaDomainEvent::CallEnded {
            peer_id: target_peer_id.to_string(),
        });
    }
}
