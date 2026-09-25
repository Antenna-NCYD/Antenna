use libp2p::Multiaddr;

#[flutter_rust_bridge::frb(ignore)]
#[derive(Clone)]
pub struct DiscoveredPeer {
    pub name: String,
    pub multiaddrs: Vec<Multiaddr>,
}

impl DiscoveredPeer {
    pub fn new() -> Self {
        Self {
            name: String::new(),
            multiaddrs: vec![],
        }
    }
}
