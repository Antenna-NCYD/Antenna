use libp2p::Multiaddr;
use serde::{Deserialize, Serialize};
use std::collections::HashSet;

#[flutter_rust_bridge::frb(ignore)]
#[derive(Clone, Serialize, Deserialize)]
pub struct DiscoveredPeer {
    pub name: String,
    pub multiaddrs: HashSet<Multiaddr>,
    pub has_info: bool,
    pub has_sent_request: bool,
}

impl DiscoveredPeer {
    pub fn new() -> Self {
        Self {
            name: String::new(),
            multiaddrs: HashSet::new(),
            has_info: false,
            has_sent_request: false,
        }
    }
}

impl Default for DiscoveredPeer {
    fn default() -> Self {
        Self::new()
    }
}
