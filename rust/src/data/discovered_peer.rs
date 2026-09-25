use std::collections::HashSet;
use libp2p::Multiaddr;
use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Clone, Serialize, Deserialize)]
pub struct DiscoveredPeer {
    pub name: String,
    pub multiaddrs: HashSet<Multiaddr>,
}

impl DiscoveredPeer {
    pub fn new() -> Self {
        Self {
            name: String::new(),
            multiaddrs: HashSet::new(),
        }
    }
}
