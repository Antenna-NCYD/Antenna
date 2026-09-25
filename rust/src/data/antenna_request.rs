use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingRequest {
    // Signaling for voice calls
    CallInvite {
        peer_id: String,
    },
    CallBye {
        peer_id: String,
    },

    // Signaling for peer discovery
    AskPeerInfo {
        from_peer_id: String,
        from_multiaddrs: Vec<String>,
    },
}
