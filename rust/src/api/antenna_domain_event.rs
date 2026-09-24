/// Events used to communicate from rust's side to the flutter's side
pub enum AntennaDomainEvent {
    Text(String),
    PeerDiscovered {
        peer_id: String,
        address: String,
    },
    PeerExpired {
        peer_id: String,
    },
    PeerIdentified {
        peer_id: String,
        agent_version: String,
    },
}
