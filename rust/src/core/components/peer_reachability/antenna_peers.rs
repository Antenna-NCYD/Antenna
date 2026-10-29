use libp2p::{Multiaddr, PeerId};
use std::collections::HashSet;
use std::sync::{Mutex, OnceLock};
use std::time::Instant;

/// Peers currently connected that advertise the Antenna protocol.
/// It's possible that peers are connected that do not advertise the Antenna protocol
/// (example: when using the dht servers)
pub(crate) struct AntennaPeers;
impl AntennaPeers {
    /// Peers couldn't be in the `AntennaPeers` struct as the `relay_access_check` shouldn't
    /// reference `self` when passing it to the `reservation_rate_limiters` and
    /// `circuit_src_rate_limiters` of the relay configuration.
    fn peers() -> &'static Mutex<HashSet<PeerId>> {
        static PEERS: OnceLock<Mutex<HashSet<PeerId>>> = OnceLock::new();
        PEERS.get_or_init(|| Mutex::new(HashSet::new()))
    }

    pub(crate) fn add_peer_for(peer_id: PeerId) {
        AntennaPeers::peers().lock().unwrap().insert(peer_id);
    }

    pub(crate) fn remove_peer_for(peer_id: &PeerId) {
        AntennaPeers::peers().lock().unwrap().remove(peer_id);
    }

    pub(crate) fn is_antenna_peer(peer_id: &PeerId) -> bool {
        AntennaPeers::peers().lock().unwrap().contains(&peer_id)
    }

    /// Rate limiter used as an access check by the relay server.
    /// Returning false makes the relay deny the reservation or the circuit.
    /// Returning true if peer is truly an antenna peer.
    pub(crate) fn relay_access_check(peer_id: PeerId, _addr: &Multiaddr, _now: Instant) -> bool {
        AntennaPeers::is_antenna_peer(&peer_id)
    }
}



#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn antenna_peer_not_discovered() {
        let antenna = PeerId::random();

        assert!(!AntennaPeers::is_antenna_peer(&antenna));
    }

    #[test]
    fn antenna_peer_discovered() {
        let antenna = PeerId::random();
        let stranger = PeerId::random();

        AntennaPeers::add_peer_for(antenna);
        assert!(AntennaPeers::is_antenna_peer(&antenna));
        assert!(!AntennaPeers::is_antenna_peer(&stranger));
    }

    fn antenna_peer_expired() {
        let antenna = PeerId::random();
        let stranger = PeerId::random();

        AntennaPeers::add_peer_for(antenna);

        AntennaPeers::remove_peer_for(&antenna);
        assert!(!AntennaPeers::is_antenna_peer(&antenna));
        assert!(!AntennaPeers::is_antenna_peer(&stranger));
    }
}
