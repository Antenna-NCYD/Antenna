use serde::{Deserialize, Serialize};

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
pub enum AntennaSignalingRequest {
    // Signaling for voice calls
    CallOffer {
        sdp: String,
    },
    CallAccepted {
        sdp: String,
    },
    CallEnded,
    IceCandidate {
        candidate: String,
        sdp_m_line_index: i32,
        sdp_m_id: String,
    },

    // Signaling for peer discovery
    AskPeerInfo,

    // Group chat
    GroupChatInvite {
        chat_id: String,
        chat_name: String,
    },
    LeaveGroupChat {
        chat_id: String,
    },

    //Direct message from 1 peer to another
    DirectMessage {
        message_id: String,
        content: String,
    },
}
