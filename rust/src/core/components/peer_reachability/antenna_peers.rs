use libp2p::{Multiaddr, PeerId};
use std::collections::{HashMap, HashSet};
use std::sync::{Mutex, MutexGuard, OnceLock};
use std::time::Instant;
use crate::api::model::peer_info::PeerInfo;

/// Information about a peer which we were able to establish a connection with.
struct InternalPeerInfo {
    exposed_peer_info: PeerInfo,
    has_sent_ask_peer_info: bool
}

impl Default for InternalPeerInfo {
    fn default() -> Self {
        Self {
            exposed_peer_info: PeerInfo{ display_name: "".to_string() },
            // TODO : Add known relays
            has_sent_ask_peer_info: false
        }
    }
}

/// Peers currently connected that advertise the Antenna protocol.
/// It's possible that peers are connected that do not advertise the Antenna protocol
/// (example: when using the dht servers)
pub(crate) struct AntennaPeers;
impl AntennaPeers {
    /// Peers couldn't be in the `AntennaPeers` struct as the `relay_access_check` shouldn't
    /// reference `self` when passing it to the `reservation_rate_limiters` and
    /// `circuit_src_rate_limiters` of the relay configuration.
    fn peers() -> &'static Mutex<HashMap<PeerId, InternalPeerInfo>> {
        static PEERS: OnceLock<Mutex<HashMap<PeerId, InternalPeerInfo>>> = OnceLock::new();
        PEERS.get_or_init(|| Mutex::new(HashMap::new()))
    }

    fn peers_lock() -> MutexGuard<'static, HashMap<PeerId, InternalPeerInfo>> {
        AntennaPeers::peers().lock().unwrap()
    }

    pub(crate) fn add_peer_for(peer_id: PeerId) {
        if AntennaPeers::contains(&peer_id) {
            return;
        }
        AntennaPeers::peers_lock().insert(peer_id, InternalPeerInfo::default());
    }

    pub(crate) fn remove_peer_for(peer_id: &PeerId) {
        AntennaPeers::peers_lock().remove(peer_id);
    }

    pub(crate) fn contains(peer_id: &PeerId) -> bool {
        AntennaPeers::peers_lock().contains_key(peer_id)
    }

    pub(crate) fn is_antenna_peer(peer_id: &PeerId) -> bool {
        AntennaPeers::contains(peer_id)
    }

    /// Rate limiter used as an access check by the relay server.
    /// Returning false makes the relay deny the reservation or the circuit.
    /// Returning true if peer is truly an antenna peer.
    pub(crate) fn relay_access_check(peer_id: PeerId, _addr: &Multiaddr, _now: Instant) -> bool {
        AntennaPeers::is_antenna_peer(&peer_id)
    }
    pub(crate) fn has_received_peer_info(peer_id: &PeerId) -> bool {
    pub(crate) fn has_sent_ask_peer_info(peer_id: &PeerId) -> bool {
        AntennaPeers::peers_lock()
            .get(peer_id)
            .map(|pi| !pi.has_received_peer_info)
            .map(|pi| pi.has_sent_ask_peer_info)
            .unwrap_or(false)
    }

    pub(crate) fn set_sent_ask_peer_info(peer_id: &PeerId) -> anyhow::Result<()> {
        AntennaPeers::peers_lock()
            .get_mut(peer_id)
            .ok_or_else(|| anyhow::anyhow!("Peer is not contained in data structure"))?
            .has_sent_ask_peer_info = true;
        Ok(())
    }

    pub(crate) fn update_exposed_peer_info(peer_id: &PeerId, peer_info: PeerInfo) -> anyhow::Result<()> {
        AntennaPeers::peers_lock()
            .get_mut(peer_id)
            .ok_or_else(|| anyhow::anyhow!("Peer is not contained in data structure"))?
            .exposed_peer_info = peer_info;
        Ok(())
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
