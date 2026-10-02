use crate::device_identity::secure_storage::{
    SecureStorage, SecureStorageError, SecureStorageResult,
};

use keyring_core::{CredentialStore, Entry, Error};
use std::sync::Arc;

pub struct KeyringStorage {
    store: Arc<CredentialStore>,
    service: String,
}

impl KeyringStorage {
    pub fn new(service: impl Into<String>) -> SecureStorageResult<Self> {
        let store =
            native_store().map_err(|error| SecureStorageError::Unavailable(error.to_string()))?;

        Ok(Self {
            store,
            service: service.into(),
        })
    }

    fn entry_for(&self, name: &str) -> SecureStorageResult<Entry> {
        if name.is_empty() {
            return Err(SecureStorageError::InvalidName(name.into()));
        }

        self.store
            .build(&self.service, name, None)
            .map_err(platform_error)
    }
}

impl SecureStorage for KeyringStorage {
    fn set_secret(&self, name: &str, secret: &[u8]) -> SecureStorageResult<()> {
        self.entry_for(name)?
            .set_secret(secret)
            .map_err(platform_error)
    }

    fn get_secret(&self, name: &str) -> SecureStorageResult<Option<Vec<u8>>> {
        match self.entry_for(name)?.get_secret() {
            Ok(secret) => Ok(Some(secret)),

            Err(Error::NoEntry) => Ok(None),

            Err(error) => Err(platform_error(error)),
        }
    }

    fn delete_secret(&self, name: &str) -> SecureStorageResult<()> {
        match self.entry_for(name)?.delete_credential() {
            Ok(()) => Ok(()),

            Err(Error::NoEntry) => Ok(()),

            Err(error) => Err(platform_error(error)),
        }
    }
}

fn platform_error(error: Error) -> SecureStorageError {
    SecureStorageError::Platform(error.to_string())
}

#[cfg(target_os = "windows")]
fn native_store() -> keyring_core::Result<Arc<CredentialStore>> {
    Ok(windows_native_keyring_store::Store::new()?)
}

#[cfg(target_os = "macos")]
fn native_store() -> keyring_core::Result<Arc<CredentialStore>> {
    Ok(apple_native_keyring_store::keychain::Store::new()?)
}

#[cfg(target_os = "ios")]
fn native_store() -> keyring_core::Result<Arc<CredentialStore>> {
    Ok(apple_native_keyring_store::protected::Store::new()?)
}

#[cfg(target_os = "android")]
fn native_store() -> keyring_core::Result<Arc<CredentialStore>> {
    Ok(android_native_keyring_store::Store::new()?)
}

#[cfg(target_os = "linux")]
fn native_store() -> keyring_core::Result<Arc<CredentialStore>> {
    Ok(zbus_secret_service_keyring_store::Store::new()?)
}

#[cfg(not(any(
    target_os = "windows",
    target_os = "macos",
    target_os = "ios",
    target_os = "android",
    target_os = "linux"
)))]
fn native_store() -> keyring_core::Result<Arc<CredentialStore>> {
    Err(Error::NotSupportedByStore(
        "no keyring store wired for this platform yet".into(),
    ))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    #[cfg_attr(not(feature = "multiplatform-tests"), ignore = "multiplatform test")]
    fn native_keyring_set_then_get_secret() {
        // Arrange
        let storage = KeyringStorage::new("antenna").unwrap();
        let name = "native_keyring_set_then_get_secret";

        // Act
        storage.set_secret(name, "A".as_bytes()).unwrap();
        let result = storage.get_secret(name).unwrap();
        storage.delete_secret(name).unwrap();

        // Assert
        assert_eq!(result, Some("A".as_bytes().to_vec()));
    }

    #[test]
    #[cfg_attr(not(feature = "multiplatform-tests"), ignore = "multiplatform test")]
    fn native_keyring_missing_secret_returns_none() {
        // Arrange
        let storage = KeyringStorage::new("antenna").unwrap();

        // Act
        let result = storage
            .get_secret("native_keyring_missing_secret_returns_none")
            .unwrap();

        // Assert
        assert_eq!(result, None);
    }
}
