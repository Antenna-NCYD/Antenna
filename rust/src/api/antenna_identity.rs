use crate::api::antenna_config::AntennaConfig;
use crate::core::peer_keypair;
use crate::device_identity::secure_storage;
use anyhow::Context;
use libp2p::identity::Keypair;
use libp2p::PeerId;

pub fn create_identity(config: AntennaConfig) -> anyhow::Result<String> {
    let storage =
        secure_storage::platform_storage(&config.app_data_dir).context("opening secure storage")?;
    let keypair = peer_keypair::create(storage.as_ref()).context("creating peer keypair")?;

    Ok(PeerId::from(keypair.public()).to_string())
}

pub fn has_identity(config: AntennaConfig, peer_id: String) -> anyhow::Result<bool> {
    Ok(load_identity(&config, &peer_id)?.is_some())
}

#[flutter_rust_bridge::frb(ignore)]
pub fn load_identity(config: &AntennaConfig, peer_id: &str) -> anyhow::Result<Option<Keypair>> {
    let storage =
        secure_storage::platform_storage(&config.app_data_dir).context("opening secure storage")?;
    peer_keypair::load(storage.as_ref(), peer_id).context("loading peer keypair")
}
