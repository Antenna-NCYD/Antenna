use crate::api::model::peer_connection_status::PeerConnectionStatus;
use crate::api::model::peer_profile::PeerProfile;
/// Events used to communicate from rust's side to the flutter's side
#[derive(Debug, Clone)]
pub enum AntennaDomainEvent {
    // General
    Text(String),
    OutboundFailure {
        peer_id: String,
        error: String,
    },

    // Meeting
    CallingPeer {
        peer_id: String,
    },
    ReceivedCallOffer {
        peer_id: String,
        sdp: String,
    },
    PeerIsRinging {
        peer_id: String,
    },
    CallAccepted {
        peer_id: String,
        sdp: String,
    },
    CallEnded {
        peer_id: String,
    },
    ReceivedIceCandidate {
        peer_id: String,
        candidate: String,
        sdp_m_line_index: i32,
        sdp_m_id: String,
    },

    // Discovery
    PeerDiscovered {
        peer_id: String,
    },
    ProfileAcquired {
        peer_id: String,
        profile: PeerProfile,
    },
    PeerExpired {
        peer_id: String,
    },
    /// Emitted when the way we are connected to an Antenna peer changes.
    PeerConnectionStatusChanged {
        peer_id: String,
        status: PeerConnectionStatus,
    },

    // Chat Room
    GroupJoined {
        conversation_id: String,
        name: String,
    },

    GroupMessageReceived {
        conversation_id: String,
        message_id: String,
        peer_id: String,
        content: String,
        sent_at: i64, // UTC
    },

    // Direct Message
    PrivateMessageReceived {
        conversation_id: String,
        message_id: String,
        peer_id: String,
        content: String,
        sent_at: i64, // UTC
    },
    PrivateMessageAcknowledged {
        peer_id: String,
        message_id: String,
    },
    PrivateMessageFailed {
        peer_id: String,
        message_id: String,
    },
}
