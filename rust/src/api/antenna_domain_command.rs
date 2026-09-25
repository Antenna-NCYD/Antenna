pub enum AntennaDomainCommand {
    // Meeting
    StartCall { peer_id: String, address: String },
    EndCall { peer_id: String },
    
    // Identify
    PublishIdentity,
    
    // Discovery
    FetchDiscoveredPeers,
}
