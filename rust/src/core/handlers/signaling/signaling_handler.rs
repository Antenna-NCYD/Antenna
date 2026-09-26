use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response;
use libp2p::request_response::{InboundRequestId, OutboundRequestId, ResponseChannel};
use libp2p_identity::PeerId;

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
            request_response::Event::OutboundFailure { .. } => {}
            request_response::Event::InboundFailure { .. } => {}
            request_response::Event::ResponseSent { .. } => {}
        }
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
            AntennaSignalingRequest::CallInvite { peer_id } => {
                self.handle_meeting_callinvite(channel, peer_id)
            }

            // Discovery
            AntennaSignalingRequest::AskPeerInfo { from_multiaddrs } => {
                self.handle_discovery_peer_info_request(
                    from_peer_id.to_string(),
                    &from_multiaddrs,
                    channel,
                );
            }
            _ => {}
        }
    }

    fn handle_response(
        &mut self,
        _response_id: OutboundRequestId,
        response: AntennaSignalingResponse,
        from_peer_id: PeerId,
    ) {
        match response {
            // Meeting
            AntennaSignalingResponse::CallRingTrying { peer_id } => {
                self.event_sink.emit(AntennaDomainEvent::Text(format!(
                    "CallRingTrying de: {peer_id}"
                )));
            }

            // Discovery
            AntennaSignalingResponse::PeerInfo { name } => {
                self.handle_discovery_peer_info_response(from_peer_id.to_string(), name)
            }
        }
    }
}
