use crate::api::model::discovered_peer::DiscoveredPeerModel;
use crate::api::model::peer_info::PeerInfo;
use std::collections::HashMap;

type PeerId = String;

/// Events used to communicate from rust's side to the flutter's side
#[derive(Debug, Clone)]
pub enum AntennaDomainEvent {
    Text(String),

    // Discovery
    PeerDiscovered {
        peer_id: String,
        address: String,
    },
    PeerInfoAcquired {
        peer_id: String,
        info: PeerInfo,
    },
    AllDiscoveredPeers {
        peers: HashMap<PeerId, DiscoveredPeerModel>,
    },
    PeerExpireMultiaddr {
        peer_id: String,
        multiaddr: String,
    },
    PeerExpired {
        peer_id: String,
    },

    // Identity
    PeerIdentified {
        peer_id: String,
        agent_version: String,
    },
}
