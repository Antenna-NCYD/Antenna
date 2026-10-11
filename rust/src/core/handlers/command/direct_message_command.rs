use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use libp2p::PeerId;

impl AntennaEngine {
    pub(super) fn handle_command_send_direct_message(
        &mut self,
        target_peer_id: String,
        message_id: String,
        content: String,
    ) {
        let Ok(peer_id) = target_peer_id.parse::<PeerId>() else {
            self.event_sink.emit(AntennaDomainEvent::Text(format!(
                "SendDirectMessage: invalid peer_id ({target_peer_id})"
            )));
            return;
        };

        let request = AntennaSignalingRequest::DirectMessage {
            message_id,
            content,
        };

        let _request_id = self
            .swarm
            .behaviour_mut()
            .signaling
            .send_request(&peer_id, request);
    }
}
