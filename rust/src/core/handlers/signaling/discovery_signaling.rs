use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::api::model::peer_info::PeerInfo;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::multiaddr::Protocol;
use libp2p::request_response::ResponseChannel;
use libp2p::Multiaddr;
use libp2p_identity::PeerId;

impl AntennaEngine {
    pub(super) fn handle_discovery_peer_info_request(
        &mut self,
        peer_id: String,
        multiaddrs: &Vec<String>,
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

        let peer_id = peer_id.parse::<PeerId>().unwrap(); // shouldn't fail

        // Activate FromSwarm::NewExternalAddrOfPeer event if peer is not already discovered
        if self.discovered_peers.contains_key(&peer_id) {
            return;
        }

        for multiaddr in multiaddrs {
            let Ok(addr) = multiaddr.parse::<Multiaddr>() else {
                self.event_sink.emit(AntennaDomainEvent::Text(format!(
                    "Invalid multiaddr: {multiaddr}"
                )));
                continue;
            };

            let addr_with_p2p = if addr.iter().any(|p| matches!(p, Protocol::P2p(_))) {
                addr.clone()
            } else {
                addr.clone().with(Protocol::P2p(peer_id))
            };

            self.swarm.add_peer_address(peer_id, addr_with_p2p.clone());
            self.swarm.add_peer_address(peer_id, addr.clone());
        }
    }

    pub(super) fn handle_discovery_peer_info_response(&mut self, peer_id: PeerId, info: PeerInfo) {
        // Send info to UI
        self.event_sink.emit(AntennaDomainEvent::PeerInfoAcquired {
            peer_id: peer_id.to_string(),
            info: info.clone(),
        });

        // Save info locally
        let discovered_peer = self.discovered_peers.entry(peer_id).or_default();
        discovered_peer.peer_info = Some(info);
        discovered_peer.has_info = true;
    }
}
