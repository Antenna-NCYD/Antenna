use crate::api::model::peer_profile::PeerProfile;
use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingResponse {
    Acknowledged,

    // Meeting
    ReceivedCallAndRinging,

    // Discovery
    ProfileAvailable { profile: PeerProfile },
    ProfileUnavailable,

    // Group chat
    GroupInviteReceived,

    //Private message
    PrivateMessageAcknowledged { message_id: String },
}
