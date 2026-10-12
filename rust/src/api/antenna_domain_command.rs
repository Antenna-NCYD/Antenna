use crate::api::model::peer_info::PeerInfo;
use std::collections::HashSet;

pub enum AntennaDomainCommand {
    // Meeting
    StartCall {
        peer_id: String,
    },
    AcceptCall {
        peer_id: String,
    },
    RefuseCall {
        peer_id: String,
    },
    CancelCall {
        peer_id: String,
    },
    EndCall {
        peer_id: String,
    },

    // Identify
    PublishIdentity,

    // Discovery
    SyncProfile {
        info: PeerInfo,
    },

    // Group Chat
    CreateGroupChat {
        chat_id: String,
        peer_ids: HashSet<String>,
    },
    InviteToGroupChat {
        chat_id: String,
        peer_ids: HashSet<String>,
    },
    SendGroupChatMessage {
        chat_id: String,
        content: String,
    },

    //Direct message
    SendDirectMessage {
        peer_id: String,
        message_id: String,
        content: String,
    },
}
