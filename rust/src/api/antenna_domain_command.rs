use crate::api::model::peer_info::PeerInfo;

pub enum AntennaDomainCommand {
    // Meeting
    StartCall { peer_id: String },
    AcceptCall { peer_id: String },
    RefuseCall { peer_id: String },
    CancelCall { peer_id: String },
    EndCall { peer_id: String },

    // Identify
    PublishIdentity,

    // Discovery
    FetchDiscoveredPeers,
    SyncProfile { info: PeerInfo },
}
