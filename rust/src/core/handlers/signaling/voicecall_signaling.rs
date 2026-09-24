use libp2p::request_response::{InboundRequestId, OutboundRequestId, ResponseChannel};
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;

impl AntennaEngine {
    pub(super) fn handle_voicecall_callinvite(&mut self, channel: ResponseChannel<AntennaSignalingResponse>, peer_id: String) {
        self.event_sink.emit(AntennaDomainEvent::Text(format!(
            "CallInvite de: {peer_id}"
        )));

        let res = AntennaSignalingResponse::CallRingTrying { peer_id };

        let _ = self
            .swarm
            .behaviour_mut()
            .signaling
            .send_response(channel, res);
        self.event_sink.emit(AntennaDomainEvent::Text(
            "CallInvite: -- Envoyé une réponse".to_string(),
        ));
    }
}