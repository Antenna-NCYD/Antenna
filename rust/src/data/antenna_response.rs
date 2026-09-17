use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingResponse {
    CallRingTrying {
        peer_id: String
    }
}