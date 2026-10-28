use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::api::model::peer_info::PeerInfo;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::ResponseChannel;
use libp2p::PeerId;

impl AntennaEngine {
    pub(super) fn handle_discovery_peer_info_request(
        &mut self,
        channel: ResponseChannel<AntennaSignalingResponse>,
    ) {
        // TODO : One day, should be able to tell if they already acquainted themselves before (are friends, friend of a friend, etc)
        if let Some(info) = self.profile.peer_info() {
            let _ = self
                .swarm
                .behaviour_mut()
                .signaling
                .send_response(channel, AntennaSignalingResponse::PeerInfo { info });
        }
    }

    pub(super) fn handle_discovery_peer_info_response(&mut self, peer_id: PeerId, info: PeerInfo) {
        tracing::debug!(peer = %peer_id, "peer info received");
        // Send info to UI
        self.event_sink.emit(AntennaDomainEvent::PeerInfoAcquired {
            peer_id: peer_id.to_string(),
            info,
        });
    }
}
