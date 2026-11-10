use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::ResponseChannel;
use libp2p::PeerId;

impl AntennaEngine {
    //handles a direct-message request received from another per
    pub(super) fn handle_private_message_request(
        &mut self,
        from_peer_id: PeerId,
        conversation_id: String,
        message_id: String,
        content: String,
        sent_at: i64,
        channel: ResponseChannel<AntennaSignalingResponse>,
    ) {
        tracing::debug!(peer = %from_peer_id, %message_id, "direct message received");
        self.event_sink
            .emit(AntennaDomainEvent::PrivateMessageReceived {
                conversation_id,
                peer_id: from_peer_id.to_string(),
                message_id: message_id.clone(),
                content,
                sent_at,
            });

        let response = AntennaSignalingResponse::PrivateMessageAcknowledged { message_id };
        if self
            .swarm
            .behaviour_mut()
            .signaling
            .send_response(channel, response)
            .is_err()
        {
            tracing::debug!(peer = %from_peer_id, "direct message acknowledgement not sent");
        }
    }

    //handles Bob's ACK received by Alice
    pub(super) fn handle_direct_message_acknowledged(
        &mut self,
        from_peer_id: PeerId,
        message_id: String,
    ) {
        tracing::debug!(peer = %from_peer_id, %message_id, "direct message acknowledged");
        self.event_sink
            .emit(AntennaDomainEvent::PrivateMessageAcknowledged {
                peer_id: from_peer_id.to_string(),
                message_id,
            })
    }
}
