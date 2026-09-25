use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingResponse {
    // Voicecall
    CallRingTrying {
        peer_id: String,
    },

    // Discovery
    PeerInfo {
        peer_id: String,
        // TODO : Once this and profiling are finished, add more necessary values here.
        name: String,
    },
}
