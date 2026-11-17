use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::ResponseChannel;
use libp2p::PeerId;

impl AntennaEngine {
    pub(super) fn handle_meeting_call_offer(
        &mut self,
        channel: ResponseChannel<AntennaSignalingResponse>,
        peer_id: PeerId,
        sdp: String,
    ) {
        tracing::info!(peer = %peer_id, "call offer received");
        // To tell flutter to ring - incoming call
        self.event_sink.emit(AntennaDomainEvent::ReceivedCallOffer {
            peer_id: peer_id.to_string(),
            sdp,
        });

        let res = AntennaSignalingResponse::ReceivedCallAndRinging;

        let _ = self
            .swarm
            .behaviour_mut()
            .signaling
            .send_response(channel, res);
    }

    pub(super) fn handle_meeting_call_accepted(
        &mut self,
        channel: ResponseChannel<AntennaSignalingResponse>,
        from_peer_id: PeerId,
        sdp: String,
    ) {
        tracing::info!(peer = %from_peer_id, "call accepted by peer");
        self.event_sink.emit(AntennaDomainEvent::CallAccepted {
            peer_id: from_peer_id.to_string(),
            sdp,
        });
        self.acknowledge(channel);
    }

    pub(super) fn handle_meeting_received_call_and_ringing(&mut self, from_peer_id: PeerId) {
        tracing::info!(peer = %from_peer_id, "peer is ringing");
        self.event_sink.emit(AntennaDomainEvent::PeerIsRinging {
            peer_id: from_peer_id.to_string(),
        });
    }

    pub(super) fn handle_meeting_call_ended(
        &mut self,
        channel: ResponseChannel<AntennaSignalingResponse>,
        from_peer_id: PeerId,
    ) {
        tracing::info!(peer = %from_peer_id, "call ended by peer");
        self.event_sink.emit(AntennaDomainEvent::CallEnded {
            peer_id: from_peer_id.to_string(),
        });
        self.acknowledge(channel);
    }

    pub(super) fn handle_meeting_received_ice_candidate(
        &mut self,
        channel: ResponseChannel<AntennaSignalingResponse>,
        from_peer_id: PeerId,
        candidate: String,
        sdp_m_line_index: i32,
        sdp_m_id: String,
    ) {
        self.event_sink
            .emit(AntennaDomainEvent::ReceivedIceCandidate {
                peer_id: from_peer_id.to_string(),
                candidate,
                sdp_m_line_index,
                sdp_m_id,
            });
        self.acknowledge(channel);
    }
}
