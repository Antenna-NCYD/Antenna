use flutter_rust_bridge::frb;
use serde::{Deserialize, Serialize};

/// How we are currently connected to a peer.
/// TODO : Suggestion: relay could represented blue, connection as green, disconnected as yellow (since we could still re-establish a new connection), and offline as red.
/// TODO : We could add antenna_relay (greenish?), public_dht_relay (cannot call btw) (blue).
#[frb]
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
pub enum PeerConnectionStatus {
    /// Connected without going through a relay.
    Direct,
    /// Only connected through a relay.
    Relayed,
    Disconnected,
    Offline,
}
