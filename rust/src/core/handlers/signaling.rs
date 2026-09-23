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
            request_response::Event::Message {
                peer: _, message, ..
            } => match message {
                request_response::Message::Request {
                    request_id: _,
                    request,
                    channel,
                } => {
                    if let AntennaSignalingRequest::CallInvite { peer_id } = request {
                        self.event_sink
                            .handle_event(AntennaDomainEvent::Text(format!(
                                "CallInvite de: {peer_id}"
                            )));

                        let res = AntennaSignalingResponse::CallRingTrying { peer_id };

                        let _ = self
                            .swarm
                            .behaviour_mut()
                            .signaling
                            .send_response(channel, res);
                        self.event_sink.handle_event(AntennaDomainEvent::Text(
                            "CallInvite: -- Envoyé une réponse".to_string(),
                        ));
                    }
                }
                request_response::Message::Response {
                    request_id: _,
                    response,
                } => match response {
                    AntennaSignalingResponse::CallRingTrying { peer_id } => {
                        self.event_sink
                            .handle_event(AntennaDomainEvent::Text(format!(
                                "CallRingTrying de: {peer_id}"
                            )));
                    }
                },
            },
            request_response::Event::OutboundFailure { .. } => {}
            request_response::Event::InboundFailure { .. } => {}
            request_response::Event::ResponseSent { .. } => {}
        }
    }
}
