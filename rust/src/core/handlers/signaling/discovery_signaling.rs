use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::api::model::peer_profile::PeerProfile;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::ResponseChannel;
use libp2p::PeerId;

impl AntennaEngine {
    pub(super) fn handle_profile_request(
        &mut self,
        channel: ResponseChannel<AntennaSignalingResponse>,
    ) {
        // TODO : One day, should be able to tell if they already acquainted themselves before (are friends, friend of a friend, etc)
        let response = match self.profile.current() {
            Some(profile) => AntennaSignalingResponse::ProfileAvailable { profile },
            None => AntennaSignalingResponse::ProfileUnavailable,
        };
        if self
            .swarm
            .behaviour_mut()
            .signaling
            .send_response(channel, response)
            .is_err()
        {
            tracing::debug!("peer profile response not sent");
        }
    }

    pub(super) fn handle_profile_response(&mut self, peer_id: PeerId, profile: PeerProfile) {
        tracing::debug!(peer = %peer_id, "peer profile received");
        self.peers
            .update_peer_profile(&peer_id, profile.clone())
            .unwrap_or_else(|err| {
                tracing::warn!(peer = %peer_id, %err, "could not update exposed peer profile");
            });
        // Send profile to UI
        self.event_sink.emit(AntennaDomainEvent::ProfileAcquired {
            peer_id: peer_id.to_string(),
            profile,
        });
    }

    pub(crate) fn request_missing_profiles(&mut self) {
        for peer_id in self.peers.connected_antenna_peers_without_profile() {
            self.request_peer_profile(&peer_id);
        }
    }

    pub(super) fn handle_profile_unavailable(&mut self, peer_id: &PeerId) {
        tracing::debug!(peer = %peer_id, "peer has no profile yet");
        self.peers.reset_profile_requested(peer_id);
    }

    pub(crate) fn request_peer_profile(&mut self, peer: &PeerId) {
        if self.peers.has_requested_profile(peer) {
            return;
        }
        tracing::debug!("Asking for peer profile peer={}", peer);

        self.event_sink.emit(AntennaDomainEvent::PeerDiscovered {
            peer_id: peer.to_string(),
        });
        let _ = self
            .swarm
            .behaviour_mut()
            .signaling
            .send_request(peer, AntennaSignalingRequest::AskProfile);

        self.peers
            .set_profile_requested(peer)
            .unwrap_or_else(|err| {
                tracing::warn!(%peer, %err, "could not mark the peer profile request as sent");
            });
    }
}
