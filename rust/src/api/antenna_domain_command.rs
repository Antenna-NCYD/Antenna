use crate::api::model::peer_info::PeerInfo;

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
    RefuseCall {
        peer_id: String,
    },
    CancelCall {
        peer_id: String,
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
        info: PeerInfo,
    },
}
