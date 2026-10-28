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
            tracing::warn!(
                peer_id = %target_peer_id,
                %message_id,
                "SendDirectMessage: invalid peer id"
            );
            return;
        };

        tracing::debug!(peer = %peer_id, %message_id, "direct message sent");
        let request = AntennaSignalingRequest::DirectMessage {
            message_id: message_id.clone(),
            content,
        };

        let _request_id = self
            .swarm
            .behaviour_mut()
            .signaling
            .send_request(&peer_id, request);

        self.pending_direct_messages
            .insert(_request_id, (peer_id, message_id.clone()));

        tracing::debug!(peer = %peer_id, %message_id, "direct message request queued");
    }
}
