use crate::api::model::peer_info::PeerInfo;
use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingResponse {
    // Meeting
    ReceivedCallAndRinging,

    // Discovery
    PeerInfo { info: PeerInfo },
    PeerInfoUnavailable,

    // Group chat
    GroupChatInviteReceived,

    //Direct message
    DirectMessageAcknowledged { message_id: String },
}
