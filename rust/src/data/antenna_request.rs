use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingRequest {
    // Signaling for voice calls
    CallOffer,
    CallAccepted,
    CallRefused,
    CallCanceled,
    CallEnded,

    // Signaling for peer discovery
    AskPeerInfo,

    // Group chat
    GroupChatInvite { chat_id: String },

    //Direct message from 1 peer to another
    DirectMessage { message_id: String, content: String },
}
