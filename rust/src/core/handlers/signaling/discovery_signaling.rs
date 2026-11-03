use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::api::model::peer_info::PeerInfo;
use crate::core::antenna_engine::AntennaEngine;
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::ResponseChannel;
use libp2p::PeerId;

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
            tracing::error!("Failed to update exposed peer info: {}", err);
        });
        // Send info to UI
        self.event_sink.emit(AntennaDomainEvent::PeerInfoAcquired {
            peer_id: peer_id.to_string(),
            info,
        });
    }

    pub(crate) fn request_peer_info_after_discovery(&mut self, peer: &PeerId) {
        if AntennaPeers::has_sent_ask_peer_info(peer) {
            return;
        }
        tracing::debug!("Asking for peer info peer={}", peer);

        self.event_sink.emit(AntennaDomainEvent::PeerDiscovered {
            peer_id: peer.to_string(),
        });
        let _ = self
            .swarm
            .behaviour_mut()
            .signaling
            .send_request(peer, AntennaSignalingRequest::AskPeerInfo);

        AntennaPeers::set_sent_ask_peer_info(peer).unwrap_or_else(|err| {
            tracing::error!("Failed to update exposed peer info: {}", err);
        });
    }
}
