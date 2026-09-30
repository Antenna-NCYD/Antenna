use crate::device_identity::secure_storage::{SecureStorage, SecureStorageError};
use libp2p_identity::{DecodingError, Keypair, PeerId};

const PEER_KEYPAIR_SECRET_NAME: &str = "antenna.peer-keypair";

#[derive(Debug, thiserror::Error)]
pub enum PeerKeypairError {
    #[error("secure storage error: {0}")]
    Storage(#[from] SecureStorageError),
    #[error("peer keypair encoding failed: {0}")]
    Encoding(DecodingError),
}

pub fn load(storage: &dyn SecureStorage, peer_id: &str) -> Option<Keypair> {
    let bytes = storage.get_secret(PEER_KEYPAIR_SECRET_NAME).ok()??;
    let keypair = Keypair::from_protobuf_encoding(&bytes).ok()?;
    (PeerId::from(keypair.public()).to_string() == peer_id).then_some(keypair)
}

pub fn create(storage: &dyn SecureStorage) -> Result<Keypair, PeerKeypairError> {
    let keypair = Keypair::generate_ed25519();
    let bytes = keypair
        .to_protobuf_encoding()
        .map_err(PeerKeypairError::Encoding)?;

    storage.set_secret(PEER_KEYPAIR_SECRET_NAME, &bytes)?;

    Ok(keypair)
}

pub fn load_or_create(storage: &dyn SecureStorage) -> Result<Keypair, PeerKeypairError> {
    match storage.get_secret(PEER_KEYPAIR_SECRET_NAME)? {
        Some(bytes) => match Keypair::from_protobuf_encoding(&bytes) {
            Ok(keypair) => Ok(keypair),
            Err(_) => create(storage),
        },
        None => create(storage),
    }
}
