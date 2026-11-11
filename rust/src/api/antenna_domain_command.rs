use crate::api::model::peer_profile::PeerProfile;
use std::collections::HashSet;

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
    CreateGroupChat {
        chat_id: String,
        peer_ids: HashSet<String>,
        chat_name: String,
    },
    InviteToGroupChat {
        chat_id: String,
        peer_ids: HashSet<String>,
        chat_name: String,
    },
    SubToTopic {
        chat_id: String,
    },
    SendGroupChatMessage {
        chat_id: String,
        content: String,
    },
    QuitGroupChat {
        chat_id: String,
    },

    //Direct message
    SendDirectMessage {
        peer_id: String,
        message_id: String,
        content: String,
    },

    // General
    ToggleListenners {
        toggle: bool,
    },
    CloseAllConnections,
}
