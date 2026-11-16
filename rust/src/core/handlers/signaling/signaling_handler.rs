use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response;
use libp2p::request_response::{
    InboundRequestId, OutboundFailure, OutboundRequestId, ResponseChannel,
};
use libp2p::swarm::ConnectionId;
use libp2p::PeerId;

impl AntennaEngine {
    /// Handles signaling request response event.
    pub(crate) fn handle_signaling(
        &mut self,
        event: request_response::Event<AntennaSignalingRequest, AntennaSignalingResponse>,
    ) {
        match event {
            request_response::Event::Message {
                peer: peer_id,
                message,
                ..
            } => match message {
                request_response::Message::Request {
                    request_id,
                    request,
                    channel,
                } => self.handle_request(request_id, request, peer_id, channel),

                request_response::Message::Response {
                    request_id,
                    response,
                } => self.handle_response(request_id, response, peer_id),
            },
            request_response::Event::OutboundFailure {
                peer,
                connection_id,
                request_id,
                error,
            } => self.handle_outbound_failure(peer, connection_id, request_id, error),
            request_response::Event::InboundFailure { peer, error, .. } => {
                tracing::debug!(%peer, %error, "inbound signaling failed")
            }
            request_response::Event::ResponseSent { .. } => {}
        }
    }

    fn handle_outbound_failure(
        &mut self,
        peer: PeerId,
        _connection_id: ConnectionId,
        _request_id: OutboundRequestId,
        error: OutboundFailure,
    ) {
        if let Some((target_peer_id, message_id)) =
            self.pending_direct_messages.remove(&_request_id)
        {
            tracing::warn!(
                peer =%target_peer_id,
                %message_id,
                %_request_id,
                %error,
                "direct message delivery not confirmed"
            );
        } else {
            tracing::debug!(
                %peer,
                %_request_id,
                %error,
                "signaling request failed"
            );
        }

        // TODO : Right now, the emit is not used by Flutter, but it should be used to notify the user that the signaling failed.
        self.event_sink.emit(AntennaDomainEvent::OutboundFailure {
            peer_id: peer.to_string(),
            error: error.to_string(),
        })
    }

    fn handle_request(
        &mut self,
        _request_id: InboundRequestId,
        request: AntennaSignalingRequest,
        from_peer_id: PeerId,
        channel: ResponseChannel<AntennaSignalingResponse>,
    ) {
        match request {
            // Meeting
            AntennaSignalingRequest::CallOffer { sdp } => {
                self.handle_meeting_call_offer(channel, from_peer_id, sdp)
            }
            AntennaSignalingRequest::CallAccepted { sdp } => {
                self.handle_meeting_call_accepted(channel, from_peer_id, sdp)
            }
            AntennaSignalingRequest::CallEnded => self.handle_meeting_call_ended(from_peer_id),
            AntennaSignalingRequest::IceCandidate {
                candidate,
                sdp_m_line_index,
                sdp_m_id,
            } => self.handle_meeting_received_ice_candidate(
                from_peer_id,
                candidate,
                sdp_m_line_index,
                sdp_m_id,
            ),

            // Discovery
            AntennaSignalingRequest::AskPeerInfo => {
                self.handle_discovery_peer_info_request(channel)
            }

            // Group chat
            AntennaSignalingRequest::GroupInvite {
                conversation_id,
                name,
            } => {
                (self).handle_group_chat_invited(conversation_id, name, channel);
            }

            // Direct message
            AntennaSignalingRequest::PrivateMessage {
                conversation_id,
                message_id,
                content,
                sent_at,
            } => self.handle_private_message_request(
                from_peer_id,
                conversation_id,
                message_id,
                content,
                sent_at,
                channel,
            ),
            _ => {}
        }
    }

    fn handle_response(
        &mut self,
        _response_id: OutboundRequestId,
        response: AntennaSignalingResponse,
        from_peer_id: PeerId,
    ) {
        if let Some((expected_peer, expected_message_id)) =
            self.pending_direct_messages.remove(&_response_id)
        {
            match response {
                AntennaSignalingResponse::PrivateMessageAcknowledged { message_id }
                    if from_peer_id == expected_peer && message_id == expected_message_id =>
                {
                    tracing::debug!(
                        peer = %from_peer_id,
                        %message_id,
                        request_id = %_response_id,
                        "direct message response matched"
                    );

                    self.handle_direct_message_acknowledged(from_peer_id, message_id);
                }

                _ => {
                    tracing::warn!(
                        peer = %from_peer_id,
                        expected_peer = %expected_peer,
                        message_id = %expected_message_id,
                        request_id = %_response_id,
                        "unexpected response to direct message request"
                    );

                    // TODO: need to emit a specific failure event to Flutter in Message status ticket.
                }
            }

            return;
        }
        match response {
            // Meeting
            AntennaSignalingResponse::ReceivedCallAndRinging => {
                self.handle_meeting_received_call_and_ringing(from_peer_id);
            }

            // Discovery
            AntennaSignalingResponse::PeerInfo { info } => {
                self.handle_discovery_peer_info_response(from_peer_id, info)
            }
            AntennaSignalingResponse::PeerInfoUnavailable => {
                tracing::debug!(peer = %from_peer_id, "peer has no profile yet");
            }

            AntennaSignalingResponse::GroupInviteReceived => {
                tracing::debug!(peer = %from_peer_id, "group chat invite received by peer");
            }

            AntennaSignalingResponse::PrivateMessageAcknowledged { message_id } => {
                tracing::warn!(
                    peer = %from_peer_id,
                    %message_id,
                    request_id = %_response_id,
                    "direct message acknowledgement without pending request"
                );
            }
        }
    }
}
