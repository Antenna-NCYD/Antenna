use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingRequest {
    CallInvite {
        peer_id: String,
    },
    CallBye {
        peer_id: String
    }
}