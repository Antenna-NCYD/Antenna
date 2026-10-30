use crate::device_identity::secure_storages::file_storage::FileStorage;
use crate::device_identity::secure_storages::keyring_storage::KeyringStorage;
use std::path::Path;

const KEYRING_SERVICE: &str = "net.ncyd.antenna";
const SECRETS_DIR_NAME: &str = "secrets";

pub type SecureStorageResult<T> = Result<T, SecureStorageError>;

#[derive(Debug, thiserror::Error)]
pub enum SecureStorageError {
    #[error("invalid secret name: {0}")]
    InvalidName(String),
    #[error("secure storage unavailable: {0}")]
    Unavailable(String),
    #[error("platform error: {0}")]
    Platform(String),
    #[error("I/O error: {0}")]
    Io(#[from] std::io::Error),
}

pub trait SecureStorage {
    fn set_secret(&self, name: &str, secret: &[u8]) -> SecureStorageResult<()>;
    fn get_secret(&self, name: &str) -> SecureStorageResult<Option<Vec<u8>>>;
    fn delete_secret(&self, name: &str) -> SecureStorageResult<()>;
}

pub fn platform_storage(app_data_dir: &str) -> SecureStorageResult<Box<dyn SecureStorage>> {
    with_file_fallback(KeyringStorage::new(KEYRING_SERVICE), app_data_dir)
}

fn with_file_fallback(
    keyring: SecureStorageResult<KeyringStorage>,
    app_data_dir: &str,
) -> SecureStorageResult<Box<dyn SecureStorage>> {
    match keyring {
        Ok(storage) => {
            tracing::debug!("using keyring secure storage");
            Ok(Box::new(storage))
        }
        Err(error) => {
            tracing::warn!(%error, "keyring unavailable, falling back to file storage");
            let secrets_dir = Path::new(app_data_dir).join(SECRETS_DIR_NAME);
            Ok(Box::new(FileStorage::new(secrets_dir)?))
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn unavailable_keyring_falls_back_to_file() {
        // Arrange
        let dir = tempfile::tempdir().unwrap();
        let keyring = Err(SecureStorageError::Unavailable("no keyring".into()));

        // Act
        let storage = with_file_fallback(keyring, dir.path().to_str().unwrap()).unwrap();
        storage.set_secret("fallback_test", "A".as_bytes()).unwrap();

        // Assert
        let result = storage.get_secret("fallback_test").unwrap();
        assert_eq!(result, Some("A".as_bytes().to_vec()));
        assert!(dir
            .path()
            .join(SECRETS_DIR_NAME)
            .join("fallback_test")
            .exists());
    }

    #[test]
    #[cfg_attr(not(feature = "multiplatform-tests"), ignore = "multiplatform test")]
    fn native_keyring_is_used_when_available() {
        // Arrange
        let dir = tempfile::tempdir().unwrap();
        let name = "native_keyring_is_used_when_available";

        // Act
        let storage = with_file_fallback(
            KeyringStorage::new(KEYRING_SERVICE),
            dir.path().to_str().unwrap(),
        )
        .unwrap();
        storage.set_secret(name, "A".as_bytes()).unwrap();
        let result = storage.get_secret(name).unwrap();
        storage.delete_secret(name).unwrap();

        // Assert
        assert_eq!(result, Some("A".as_bytes().to_vec()));
        assert!(!dir.path().join(SECRETS_DIR_NAME).exists());
    }
}
