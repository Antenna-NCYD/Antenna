use crate::data::discovered_peer::DiscoveredPeer;
use flutter_rust_bridge::frb;
use std::collections::HashSet;

#[frb]
#[derive(Debug, Clone)]
pub struct DiscoveredPeerModel {
    pub name: String,
    pub multiaddrs: HashSet<String>,
}
impl DiscoveredPeerModel {
    pub fn from(discovered_peer: &DiscoveredPeer) -> Self {
        DiscoveredPeerModel {
            name: discovered_peer.name.clone(),
            multiaddrs: discovered_peer
                .multiaddrs
                .iter()
                .map(|addr| addr.to_string())
                .collect(),
        }
    }
}
