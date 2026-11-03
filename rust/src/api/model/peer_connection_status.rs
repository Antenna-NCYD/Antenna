use flutter_rust_bridge::frb;

/// How we are currently connected to a peer.
#[frb]
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum PeerConnectionStatus {
    /// Connected without going through a relay.
    Direct,
    /// Only connected through a relay.
    Relayed,
    Disconnected,
}
