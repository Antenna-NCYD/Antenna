use crate::api::model::peer_profile::PeerProfile;
use serde::{Deserialize, Serialize};
use std::collections::HashSet;

#[derive(Debug, Serialize, Deserialize)]
pub enum AntennaDomainCommand {
    // Meeting
    StartCall {
        peer_id: String,
        sdp: String,
    },
    AcceptCall {
        peer_id: String,
        sdp: String,
    },
    EndCall {
        peer_id: String,
    },
    SendIceCandidate {
        peer_id: String,
        candidate: String,
        sdp_m_line_index: i32,
        sdp_m_id: String,
    },

    // Identify
    PublishIdentity,

    // Discovery
    SyncProfile {
        profile: PeerProfile,
    },
    ToggleLocalDiscovery {
        toggle: bool,
    },
    ToggleExternalDiscovery {
        toggle: bool,
    },

    // Group Chat
    CreateGroup {
        conversation_id: String,
        peer_ids: HashSet<String>,
        name: String,
    },
    InviteToGroup {
        conversation_id: String,
        peer_ids: HashSet<String>,
        name: String,
    },
    SubToTopic {
        conversation_id: String,
    },
    SendGroupMessage {
        conversation_id: String,
        content: String,
        sent_at: i64, // UTC
    },
    QuitGroup {
        conversation_id: String,
    },

    //Direct message
    SendPrivateMessage {
        peer_id: String,
        conversation_id: String,
        message_id: String,
        content: String,
        sent_at: i64, // UTC
    },

    // General
    ToggleListenners {
        toggle: bool,
    },
    CloseAllConnections,
}
