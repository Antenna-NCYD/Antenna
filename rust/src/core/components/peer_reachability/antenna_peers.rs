use crate::api::model::peer_connection_status::PeerConnectionStatus;
use crate::api::model::peer_info::PeerInfo;
use libp2p::core::transport::ListenerId;
use libp2p::swarm::ConnectionId;
use libp2p::{Multiaddr, PeerId};
use std::collections::HashMap;
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::{Mutex, MutexGuard, OnceLock};
use std::time::Instant;

/// A few reservations are enough: they only have to keep us reachable for peers that can't dial us directly.
const MAX_RELAY_RESERVATIONS: usize = 2;

/// Information about a peer which we were able to establish a connection with.
struct InternalPeerInfo {
    exposed_peer_info: PeerInfo,
    has_sent_ask_peer_info: bool,
    is_confirmed_antenna: bool,
    is_dht_candidate: bool,
    /// Open connections to the peer. The value tells if the connection is relayed.
    connections: HashMap<ConnectionId, bool>,
    reported_status: PeerConnectionStatus,
    relay_addr: Option<Multiaddr>,
    /// Lowest first
    relay_priority: u64,
    relay_reservation: Option<ListenerId>,
}

impl InternalPeerInfo {
    fn status(&self) -> PeerConnectionStatus {
        if self.connections.is_empty() {
            PeerConnectionStatus::Disconnected
        } else if self.connections.values().any(|relayed| !relayed) {
            // A single direct connection is enough, e.g. after a hole punch.
            PeerConnectionStatus::Direct
        } else {
            PeerConnectionStatus::Relayed
        }
    }

    /// Entries of peers that are neither antenna peers nor candidates only exist while connected.
    fn is_unused(&self) -> bool {
        !self.is_confirmed_antenna
            && !self.is_dht_candidate
            && self.connections.is_empty()
            && self.relay_addr.is_none()
            && self.relay_reservation.is_none()
    }
}

impl Default for InternalPeerInfo {
    fn default() -> Self {
        Self {
            exposed_peer_info: PeerInfo {
                display_name: "".to_string(),
            },
            // TODO : Add known relays
            has_sent_ask_peer_info: false,
            is_confirmed_antenna: true,
            is_dht_candidate: false,
            connections: HashMap::new(),
            reported_status: PeerConnectionStatus::Disconnected,
            relay_addr: None,
            relay_priority: 0,
            relay_reservation: None,
        }
    }
}

fn next_relay_priority() -> u64 {
    static COUNTER: AtomicU64 = AtomicU64::new(0);
    COUNTER.fetch_add(1, Ordering::Relaxed)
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

    pub(crate) fn add_dht_candidate(peer_id: PeerId) -> bool {
        let mut peers = AntennaPeers::peers_lock();
        if peers.contains_key(&peer_id) {
            return false;
        }
        peers.insert(
            peer_id,
            InternalPeerInfo {
                is_confirmed_antenna: false,
                is_dht_candidate: true,
                ..InternalPeerInfo::default()
            },
        );
        true
    }

    /// Removes a peer that was only a candidate (never confirmed as an antenna peer).
    /// Returns true if the peer was a candidate.
    pub(crate) fn remove_dht_candidate(peer_id: &PeerId) -> bool {
        let mut peers = AntennaPeers::peers_lock();
        let Some(info) = peers.get_mut(peer_id) else {
            return false;
        };
        let was_candidate = info.is_dht_candidate;
        info.is_dht_candidate = false;
        if info.is_unused() {
            peers.remove(peer_id);
        }
        was_candidate
    }

    pub(crate) fn connection_opened(peer_id: PeerId, connection_id: ConnectionId, relayed: bool) {
        AntennaPeers::peers_lock()
            .entry(peer_id)
            .or_insert_with(|| InternalPeerInfo {
                is_confirmed_antenna: false,
                ..InternalPeerInfo::default()
            })
            .connections
            .insert(connection_id, relayed);
    }

    pub(crate) fn connection_closed(peer_id: &PeerId, connection_id: &ConnectionId) {
        let mut peers = AntennaPeers::peers_lock();
        if let Some(info) = peers.get_mut(peer_id) {
            info.connections.remove(connection_id);
            if info.is_unused() {
                peers.remove(peer_id);
            }
        }
    }

    pub(crate) fn connection_status_change(peer_id: &PeerId) -> Option<PeerConnectionStatus> {
        let mut peers = AntennaPeers::peers_lock();
        let info = peers.get_mut(peer_id)?;
        if !info.is_confirmed_antenna {
            return None;
        }
        let status = info.status();
        if status == info.reported_status {
            return None;
        }
        info.reported_status = status;
        Some(status)
    }

    pub(crate) fn add_relay_candidate(peer_id: PeerId, addr: Multiaddr) {
        let mut peers = AntennaPeers::peers_lock();
        let info = peers.entry(peer_id).or_insert_with(|| InternalPeerInfo {
            is_confirmed_antenna: false,
            ..InternalPeerInfo::default()
        });
        if info.relay_addr.is_none() {
            info.relay_priority = next_relay_priority();
        }
        info.relay_addr = Some(addr);
    }

    pub(crate) fn remove_relay_candidate(peer_id: &PeerId) {
        let mut peers = AntennaPeers::peers_lock();
        if let Some(info) = peers.get_mut(peer_id) {
            info.relay_addr = None;
            if info.is_unused() {
                peers.remove(peer_id);
            }
        }
    }

    pub(crate) fn needs_more_relay_reservations() -> bool {
        AntennaPeers::peers_lock()
            .values()
            .filter(|pi| pi.relay_reservation.is_some())
            .count()
            < MAX_RELAY_RESERVATIONS
    }

    /// First relay (in priority order) that we don't already hold a reservation on.
    pub(crate) fn next_relay_candidate() -> Option<(PeerId, Multiaddr)> {
        AntennaPeers::peers_lock()
            .iter()
            .filter(|(_, pi)| pi.relay_reservation.is_none())
            .filter_map(|(peer_id, pi)| {
                pi.relay_addr
                    .as_ref()
                    .map(|addr| (pi.relay_priority, *peer_id, addr.clone()))
            })
            .min_by_key(|(priority, _, _)| *priority)
            .map(|(_, peer_id, addr)| (peer_id, addr))
    }

    pub(crate) fn on_relay_reserving(peer_id: &PeerId, listener_id: ListenerId) {
        if let Some(info) = AntennaPeers::peers_lock().get_mut(peer_id) {
            info.relay_reservation = Some(listener_id);
        }
    }

    /// Moves a relay to the back, so the next attempt tries another relay first.
    pub(crate) fn deprioritize_relay(peer_id: &PeerId) {
        if let Some(info) = AntennaPeers::peers_lock().get_mut(peer_id) {
            info.relay_priority = next_relay_priority();
        }
    }

    /// Returns true if the closed listener was a relay reservation.
    pub(crate) fn on_relay_listener_closed(listener_id: ListenerId) -> bool {
        let mut peers = AntennaPeers::peers_lock();
        let Some(peer_id) = peers
            .iter()
            .find(|(_, pi)| pi.relay_reservation == Some(listener_id))
            .map(|(peer_id, _)| *peer_id)
        else {
            return false;
        };
        let info = peers.get_mut(&peer_id).expect("peer was just found");
        info.relay_reservation = None;
        info.relay_priority = next_relay_priority();
        if info.is_unused() {
            peers.remove(&peer_id);
        }
        true
    }

    /// Registers the peer as an antenna peer (also confirms a DHT candidate).
    pub(crate) fn add_peer(peer_id: PeerId) {
        AntennaPeers::peers_lock()
            .entry(peer_id)
            .and_modify(|pi| pi.is_confirmed_antenna = true)
            .or_default();
    }

    pub(crate) fn remove_peer(peer_id: &PeerId) {
        AntennaPeers::peers_lock().remove(peer_id);
    }

    pub(crate) fn is_antenna_peer(peer_id: &PeerId) -> bool {
        AntennaPeers::peers_lock()
            .get(peer_id)
            .is_some_and(|pi| pi.is_confirmed_antenna)
    }

    /// Rate limiter used as an access check by the relay server. // TODO : Use for relay servers
    /// Returning false makes the relay deny the reservation or the circuit.
    /// Returning true if peer is truly an antenna peer.
    pub(crate) fn relay_access_check(peer_id: PeerId, _addr: &Multiaddr, _now: Instant) -> bool {
        AntennaPeers::is_antenna_peer(&peer_id)
    }

    pub(crate) fn has_sent_ask_peer_info(peer_id: &PeerId) -> bool {
        AntennaPeers::peers_lock()
            .get(peer_id)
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

    /// Allows asking the peer for its info again (for example after a failed connection).
    pub(crate) fn reset_sent_ask_peer_info(peer_id: &PeerId) {
        if let Some(info) = AntennaPeers::peers_lock().get_mut(peer_id) {
            info.has_sent_ask_peer_info = false;
        }
    }

    pub(crate) fn update_exposed_peer_info(
        peer_id: &PeerId,
        peer_info: PeerInfo,
    ) -> anyhow::Result<()> {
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

        AntennaPeers::add_peer(antenna);
        assert!(AntennaPeers::is_antenna_peer(&antenna));
        assert!(!AntennaPeers::is_antenna_peer(&stranger));
    }
}
