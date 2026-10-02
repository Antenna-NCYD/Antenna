use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingResponse {
    // Meeting
    ReceivedCallAndRinging,

    // Discovery
    PeerInfo {
        // TODO : Once this and profiling are finished, add more necessary values here.
        name: String,
    },
}
