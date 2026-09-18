use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response;

impl AntennaEngine {
    /// Handles signaling request response event.
    pub(crate) fn handle_signaling(
        &mut self,
        event: request_response::Event<AntennaSignalingRequest, AntennaSignalingResponse>,
    ) {
        match event {
            request_response::Event::Message { peer, message, .. } => match message {
                request_response::Message::Request {
                    request_id: _,
                    request,
                    channel,
                } => match request {
                    AntennaSignalingRequest::CallInvite { peer_id } => {
                        let _ = self
                            .event_sink
                            .handle_event(AntennaDomainEvent::Text(format!(
                                "CallInvite de: {peer_id}"
                            )));

                        let res = AntennaSignalingResponse::CallRingTrying { peer_id };

                        let _ = self
                            .swarm
                            .behaviour_mut()
                            .signaling
                            .send_response(channel, res);
                        let _ = self.event_sink.handle_event(AntennaDomainEvent::Text(
                            "CallInvite: -- Envoyé une réponse".to_string(),
                        ));
                    }
                    _ => {}
                },
                request_response::Message::Response {
                    request_id,
                    response,
                } => match response {
                    AntennaSignalingResponse::CallRingTrying { peer_id } => {
                        let _ = self
                            .event_sink
                            .handle_event(AntennaDomainEvent::Text(format!(
                                "CallRingTrying de: {peer_id}"
                            )));
                    }
                },
                _ => {}
            },
            request_response::Event::OutboundFailure { .. } => {}
            request_response::Event::InboundFailure { .. } => {}
            request_response::Event::ResponseSent { .. } => {}
        }
    }
}
