pub enum AntennaDomainCommand {
    StartCall { peer_id: String, address: String },
    EndCall { peer_id: String },
    PublishIdentity,
}
