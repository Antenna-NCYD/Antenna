use crate::device_identity::secure_storage::{SecureStorage, SecureStorageError};
use libp2p::identity::{DecodingError, Keypair};
use libp2p::PeerId;

const PEER_KEYPAIR_SECRET_PREFIX: &str = "antenna.peer-keypair.";

#[derive(Debug, thiserror::Error)]
pub enum PeerKeypairError {
    #[error("secure storage error: {0}")]
    Storage(#[from] SecureStorageError),
    #[error("peer keypair encoding failed: {0}")]
    Encoding(DecodingError),
}

fn secret_name(peer_id: &PeerId) -> String {
    format!("{PEER_KEYPAIR_SECRET_PREFIX}{peer_id}")
}

pub fn load(
    storage: &dyn SecureStorage,
    peer_id: &str,
) -> Result<Option<Keypair>, PeerKeypairError> {
    let Ok(peer_id) = peer_id.parse::<PeerId>() else {
        tracing::warn!(peer_id, "stored peer id is not a valid peer id");
        return Ok(None);
    };
    let Some(bytes) = storage.get_secret(&secret_name(&peer_id))? else {
        return Ok(None);
    };
    let keypair = match Keypair::from_protobuf_encoding(&bytes) {
        Ok(keypair) => keypair,
        Err(error) => {
            tracing::warn!(peer = %peer_id, %error, "stored peer keypair is corrupted");
            return Ok(None);
        }
    };
    if PeerId::from(keypair.public()) != peer_id {
        tracing::warn!(peer = %peer_id, "stored peer keypair belongs to another peer id");
        return Ok(None);
    }
    Ok(Some(keypair))
}

pub fn create(storage: &dyn SecureStorage) -> Result<Keypair, PeerKeypairError> {
    let keypair = Keypair::generate_ed25519();
    let peer_id = PeerId::from(keypair.public());
    let bytes = keypair
        .to_protobuf_encoding()
        .map_err(PeerKeypairError::Encoding)?;

    storage.set_secret(&secret_name(&peer_id), &bytes)?;
    tracing::info!(peer = %peer_id, "peer keypair created");

    Ok(keypair)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::device_identity::secure_storages::file_storage::FileStorage;
    use tempfile::TempDir;

    fn storage() -> (TempDir, FileStorage) {
        let dir = tempfile::tempdir().unwrap();
        let storage = FileStorage::new(dir.path()).unwrap();

        (dir, storage)
    }

    fn peer_id_of(keypair: &Keypair) -> String {
        PeerId::from(keypair.public()).to_string()
    }

    #[test]
    fn created_keypair_is_loaded_with_its_peer_id() {
        // Arrange
        let (_dir, storage) = storage();
        let created = create(&storage).unwrap();

        // Act
        let loaded = load(&storage, &peer_id_of(&created)).unwrap();

        // Assert
        assert_eq!(
            loaded.map(|keypair| peer_id_of(&keypair)),
            Some(peer_id_of(&created))
        );
    }

    #[test]
    fn missing_secret_returns_none() {
        // Arrange
        let (_dir, storage) = storage();
        let peer_id = peer_id_of(&Keypair::generate_ed25519());

        // Act
        let loaded = load(&storage, &peer_id).unwrap();

        // Assert
        assert!(loaded.is_none());
    }

    #[test]
    fn unavailable_storage_returns_error() {
        // Arrange
        struct UnavailableStorage;
        impl SecureStorage for UnavailableStorage {
            fn set_secret(&self, _: &str, _: &[u8]) -> Result<(), SecureStorageError> {
                Err(SecureStorageError::Unavailable("locked".into()))
            }
            fn get_secret(&self, _: &str) -> Result<Option<Vec<u8>>, SecureStorageError> {
                Err(SecureStorageError::Unavailable("locked".into()))
            }
            fn delete_secret(&self, _: &str) -> Result<(), SecureStorageError> {
                Err(SecureStorageError::Unavailable("locked".into()))
            }
        }
        let peer_id = peer_id_of(&Keypair::generate_ed25519());

        // Act
        let loaded = load(&UnavailableStorage, &peer_id);

        // Assert
        assert!(matches!(loaded, Err(PeerKeypairError::Storage(_))));
    }

    #[test]
    fn corrupt_secret_returns_none() {
        // Arrange
        let (_dir, storage) = storage();
        let peer_id = peer_id_of(&Keypair::generate_ed25519());
        let name = secret_name(&peer_id.parse().unwrap());
        storage.set_secret(&name, b"not a keypair").unwrap();

        // Act
        let loaded = load(&storage, &peer_id).unwrap();

        // Assert
        assert!(loaded.is_none());
    }

    #[test]
    fn secret_holding_another_keypair_returns_none() {
        // Arrange
        let (_dir, storage) = storage();
        let expected_peer_id = peer_id_of(&Keypair::generate_ed25519());
        let name = secret_name(&expected_peer_id.parse().unwrap());
        let other_keypair = Keypair::generate_ed25519();
        storage
            .set_secret(&name, &other_keypair.to_protobuf_encoding().unwrap())
            .unwrap();

        // Act
        let loaded = load(&storage, &expected_peer_id).unwrap();

        // Assert
        assert!(loaded.is_none());
    }
}
