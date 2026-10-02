use crate::api::model::peer_info::PeerInfo;

pub enum AntennaDomainCommand {
    // Meeting
    StartCall { peer_id: String, address: String },
    EndCall { peer_id: String },

    // Identify
    PublishIdentity,

    // Discovery
    FetchDiscoveredPeers,
    SyncProfile { info: PeerInfo },
}
