use crate::api::model::peer_info::PeerInfo;
use crate::data::discovered_peer::DiscoveredPeer;
use flutter_rust_bridge::frb;
use std::collections::HashSet;

#[frb]
#[derive(Debug, Clone)]
pub struct DiscoveredPeerModel {
    pub peer_info: Option<PeerInfo>,
    pub multiaddrs: HashSet<String>,
}
impl DiscoveredPeerModel {
    pub fn from(discovered_peer: &DiscoveredPeer) -> Self {
        DiscoveredPeerModel {
            peer_info: discovered_peer.peer_info.clone(),
            multiaddrs: discovered_peer
                .multiaddrs
                .iter()
                .map(|addr| addr.to_string())
                .collect(),
        }
    }
}
