use crate::device_identity::secure_storage::{SecureStorage, SecureStorageError};
use std::fs::OpenOptions;
use std::io::Write;
use std::{fs, io::ErrorKind, path::PathBuf};

#[cfg(unix)]
use std::os::unix::fs::{DirBuilderExt, OpenOptionsExt};

pub struct FileStorage {
    secrets_dir: PathBuf,
}

impl FileStorage {
    pub fn new(secrets_dir: impl Into<PathBuf>) -> Result<Self, SecureStorageError> {
        let secrets_dir = secrets_dir.into();

        let mut builder = fs::DirBuilder::new();
        builder.recursive(true);

        #[cfg(unix)]
        builder.mode(0o700); // 0700 seul le propriétaire peut lire écrire et ouvrir le dossier

        builder.create(&secrets_dir)?;

        Ok(Self { secrets_dir })
    }

    fn path_for(&self, name: &str) -> Result<PathBuf, SecureStorageError> {
        // empêche les noms de fichier dangereux comme les chemins vers un autre dossier
        if name.is_empty() || name == "." || name == ".." || name.contains(['/', '\\']) {
            return Err(SecureStorageError::InvalidName(name.into()));
        }

        Ok(self.secrets_dir.join(name))
    }
}

impl SecureStorage for FileStorage {
    fn set_secret(&self, name: &str, secret: &[u8]) -> Result<(), SecureStorageError> {
        let path = self.path_for(name)?;

        let mut options = OpenOptions::new();

        options.write(true).create(true).truncate(true);

        #[cfg(unix)]
        options.mode(0o600); // 0600 seul le propriétaire peut lire et écrire le fichier

        let mut file = options.open(path)?;

        file.write_all(secret)?;
        file.sync_all()?; // évite que le secret reste seulement en mémoire tampon

        Ok(())
    }

    fn get_secret(&self, name: &str) -> Result<Option<Vec<u8>>, SecureStorageError> {
        match fs::read(self.path_for(name)?) {
            Ok(secret) => Ok(Some(secret)),

            Err(error) if error.kind() == ErrorKind::NotFound => Ok(None),

            Err(error) => Err(error.into()),
        }
    }

    fn delete_secret(&self, name: &str) -> Result<(), SecureStorageError> {
        match fs::remove_file(self.path_for(name)?) {
            Ok(()) => Ok(()),

            Err(error) if error.kind() == ErrorKind::NotFound => Ok(()),

            Err(error) => Err(error.into()),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    use tempfile::TempDir;

    fn storage() -> (TempDir, FileStorage) {
        let dir = tempfile::tempdir().unwrap();
        let storage = FileStorage::new(dir.path()).unwrap();

        (dir, storage)
    }

    #[test]
    fn set_then_get_secret() {
        // Arrange
        let (_dir, storage) = storage();

        // Act
        storage.set_secret("KeyA", "A".as_bytes()).unwrap();

        let result = storage.get_secret("KeyA").unwrap();

        // Assert
        assert_eq!(result, Some("A".as_bytes().to_vec()));
    }

    #[test]
    fn io_error_is_not_treated_as_missing() {
        // Arrange
        let (dir, storage) = storage();

        fs::create_dir(dir.path().join("KeyA")).unwrap();

        // Act
        let result = storage.get_secret("KeyA");

        // Assert
        assert!(result.is_err());
    }
}
