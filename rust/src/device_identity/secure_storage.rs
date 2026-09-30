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

pub fn open(app_data_dir: &str) -> SecureStorageResult<Box<dyn SecureStorage>> {
    match KeyringStorage::new(KEYRING_SERVICE) {
        Ok(storage) => Ok(Box::new(storage)),
        Err(error) => {
            tracing::warn!(%error, "keyring unavailable, falling back to file storage");
            let secrets_dir = Path::new(app_data_dir).join(SECRETS_DIR_NAME);
            Ok(Box::new(FileStorage::new(secrets_dir)?))
        }
    }
}
