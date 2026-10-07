use crate::api::antenna_config::AntennaConfig;
use crate::core::peer_keypair;
use crate::device_identity::secure_storage;
use libp2p::identity::Keypair;
use libp2p::PeerId;

pub async fn create_identity(config: AntennaConfig) -> anyhow::Result<String> {
    let storage = secure_storage::platform_storage(&config.app_data_dir)?;
    let keypair = peer_keypair::create(storage.as_ref())?;

    Ok(PeerId::from(keypair.public()).to_string())
}

#[flutter_rust_bridge::frb(ignore)]
pub fn load_identity(config: &AntennaConfig, peer_id: &str) -> Option<Keypair> {
    let storage = secure_storage::platform_storage(&config.app_data_dir).ok()?;
    peer_keypair::load(storage.as_ref(), peer_id)
}
