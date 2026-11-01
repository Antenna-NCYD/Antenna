use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::api::model::peer_info::PeerInfo;
use crate::core::antenna_engine::AntennaEngine;
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::ResponseChannel;
use libp2p::PeerId;
use tracing::log;

impl AntennaEngine {
    pub(super) fn handle_discovery_peer_info_request(
        &mut self,
        channel: ResponseChannel<AntennaSignalingResponse>,
    ) {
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
        AntennaPeers::update_exposed_peer_info(&peer_id, info.clone()).unwrap_or_else(|err| {
            log::error!("Failed to update exposed peer info: {}", err);
        });
        // Send info to UI
        self.event_sink.emit(AntennaDomainEvent::PeerInfoAcquired {
            peer_id: peer_id.to_string(),
            info,
        });
    }
}
