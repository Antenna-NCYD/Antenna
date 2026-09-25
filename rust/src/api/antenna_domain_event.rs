
/// Events used to communicate from rust's side to the flutter's side
pub enum AntennaDomainEvent {
    Text(String),

    // Discovery
    PeerDiscovered {
        peer_id: String,
        address: String,
    },
    PeerInfoAcquired {
        peer_id: String,
        name: String,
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
