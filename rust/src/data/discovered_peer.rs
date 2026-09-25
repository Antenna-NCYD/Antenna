use libp2p::Multiaddr;
use serde::{Deserialize, Serialize};
use std::collections::HashSet;

#[flutter_rust_bridge::frb(ignore)]
#[derive(Clone, Serialize, Deserialize)]
pub struct DiscoveredPeer {
    pub name: String,
    pub multiaddrs: HashSet<Multiaddr>,
    pub got_info: bool,
}

impl DiscoveredPeer {
    pub fn new() -> Self {
        Self {
            name: String::new(),
            multiaddrs: HashSet::new(),
            got_info: false,
        }
    }
}
