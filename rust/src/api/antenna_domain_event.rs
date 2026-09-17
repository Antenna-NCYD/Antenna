use serde::{Deserialize, Serialize};

//#[derive(Serialize, Deserialize)]
pub enum AntennaDomainEvent {
    Text(String),
    PeerDiscovered { peer_id: String, address: String },
    PeerExpired { peer_id: String },
}