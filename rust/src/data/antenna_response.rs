use crate::api::model::peer_profile::PeerProfile;
use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingResponse {
    // Meeting
    ReceivedCallAndRinging,

    // Discovery
    ProfileAvailable { profile: PeerProfile },
    ProfileUnavailable,

    // Group chat
    GroupChatInviteReceived,

    //Direct message
    DirectMessageAcknowledged { message_id: String },
}
