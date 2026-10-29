use libp2p::kad::RecordKey;
use sha2::{Digest, Sha256};

/// Generate a DHT key for the given kind and value.
/// We cannot use custom `put_record` in kademlia behavior because we're using a public
/// IPFS DHT server, and they don't accept them.
///
/// Instead, we're using the providers record, which this function generates the `RecordKey`.
pub fn dht_key(kind: &str, value: &str) -> RecordKey {
    let digest = Sha256::digest(format!("antenna/v1/{kind}/{value}"));

    // prefix for sha256 : https://www.ietf.org/archive/id/draft-multiformats-multihash-06.html#name-a-multihash-example
    let mut mh = vec![0x12, 0x20];

    mh.extend_from_slice(&digest);
    RecordKey::new(&mh)
}

// pub fn normalize_username(username: String) -> String {
//     username.trim().to_lowercase()
// }
