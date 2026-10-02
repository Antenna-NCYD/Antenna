use crate::api::model::peer_info::PeerInfo;
use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingResponse {
    // Voicecall
    CallRingTrying { peer_id: String },

    // Discovery
    PeerInfo { info: PeerInfo },
}
