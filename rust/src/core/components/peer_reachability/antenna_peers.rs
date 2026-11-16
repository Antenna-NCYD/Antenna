use crate::api::model::peer_connection_status::PeerConnectionStatus;
use crate::api::model::peer_info::PeerInfo;
use libp2p::core::transport::ListenerId;
use libp2p::swarm::ConnectionId;
use libp2p::{Multiaddr, PeerId};
use std::collections::HashMap;
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::{Arc, Mutex, MutexGuard};
use std::time::Instant;

/// A few reservations are enough: they only have to keep us reachable for peers that can't dial us directly.
const MAX_RELAY_RESERVATIONS: usize = 2;

/// Information about a peer which we were able to establish a connection with.
struct InternalPeerInfo {
    exposed_peer_info: PeerInfo,
    has_sent_ask_peer_info: bool,
    is_confirmed_antenna: bool,
    is_discovery_candidate: bool,
    is_offline: bool,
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
            if self.is_offline {
                PeerConnectionStatus::Offline
            } else {
                PeerConnectionStatus::Disconnected
            }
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
            && !self.is_discovery_candidate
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
            has_sent_ask_peer_info: false,
            is_confirmed_antenna: true,
            is_discovery_candidate: false,
            is_offline: false,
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
/// It's possible that some of them, do not use Antenna protocol, such as relays and dht candidates
#[derive(Clone, Default)]
pub struct AntennaPeers {
    peers: Arc<Mutex<HashMap<PeerId, InternalPeerInfo>>>,
}

impl AntennaPeers {
    fn peers_lock(&self) -> Option<MutexGuard<'_, HashMap<PeerId, InternalPeerInfo>>> {
        match self.peers.lock() {
            Ok(peers) => Some(peers),
            Err(error) => {
                tracing::error!(%error, "could not access the peers");
                None
            }
        }
    }

    /// Adds discovery candidate Not necessarily an antenna peer.
    pub(crate) fn add_discovery_candidate(&self, peer_id: PeerId) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        if let Some(info) = peers.get_mut(&peer_id) {
            info.is_discovery_candidate = true;
        } else {
            peers.insert(
                peer_id,
                InternalPeerInfo {
                    is_confirmed_antenna: false,
                    is_discovery_candidate: true,
                    ..InternalPeerInfo::default()
                },
            );
        }
    }

    /// Removes a peer that was only a candidate (never confirmed as an antenna peer).
    /// Returns true if the peer was a candidate.
    pub(crate) fn remove_discovery_candidate(&self, peer_id: &PeerId) -> bool {
        let Some(mut peers) = self.peers_lock() else {
            return false;
        };
        let Some(info) = peers.get_mut(peer_id) else {
            return false;
        };
        let was_candidate = info.is_discovery_candidate;
        info.is_discovery_candidate = false;
        if info.is_unused() {
            peers.remove(peer_id);
        }
        was_candidate
    }

    pub(crate) fn is_discovery_candidate(&self, peer_id: &PeerId) -> bool {
        let Some(peers) = self.peers_lock() else {
            return false;
        };
        if let Some(info) = peers.get(peer_id) {
            return info.is_discovery_candidate;
        }
        false
    }

    pub(crate) fn connection_opened(
        &self,
        peer_id: PeerId,
        connection_id: ConnectionId,
        relayed: bool,
    ) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        let info = peers.entry(peer_id).or_insert_with(|| InternalPeerInfo {
            is_offline: false,
            is_confirmed_antenna: false,
            ..InternalPeerInfo::default()
        });
        info.is_offline = false;
        info.connections.insert(connection_id, relayed);
    }

    pub(crate) fn connection_closed(&self, peer_id: &PeerId, connection_id: &ConnectionId) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        if let Some(info) = peers.get_mut(peer_id) {
            info.connections.remove(connection_id);
            if info.is_unused() {
                peers.remove(peer_id);
            }
        }
    }

    /// Get the connection status for a peer id that is specifically antenna's.
    /// If it's not antenna, it will return None.
    /// If there's no change, it will return None.
    pub(crate) fn antenna_connection_status_change(
        &self,
        peer_id: &PeerId,
    ) -> Option<PeerConnectionStatus> {
        let mut peers = self.peers_lock()?;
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

    pub(crate) fn add_relay_candidate(&self, peer_id: PeerId, addr: Multiaddr) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        let info = peers.entry(peer_id).or_insert_with(|| InternalPeerInfo {
            is_confirmed_antenna: false,
            ..InternalPeerInfo::default()
        });
        if info.relay_addr.is_none() {
            info.relay_priority = next_relay_priority();
        }
        info.relay_addr = Some(addr);
    }

    pub(crate) fn remove_relay_candidate(&self, peer_id: &PeerId) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        if let Some(info) = peers.get_mut(peer_id) {
            info.relay_addr = None;
            if info.is_unused() {
                peers.remove(peer_id);
            }
        }
    }

    pub(crate) fn needs_more_relay_reservations(&self) -> bool {
        let Some(peers) = self.peers_lock() else {
            return false;
        };
        let reservations = peers
            .values()
            .filter(|pi| pi.relay_reservation.is_some())
            .count();
        reservations < MAX_RELAY_RESERVATIONS
    }

    /// First relay (in priority order) that we don't already hold a reservation on.
    pub(crate) fn next_relay_candidate(&self) -> Option<(PeerId, Multiaddr)> {
        let peers = self.peers_lock()?;
        let candidate = peers
            .iter()
            .filter(|(_, pi)| pi.relay_reservation.is_none())
            .filter_map(|(peer_id, pi)| {
                pi.relay_addr
                    .as_ref()
                    .map(|addr| (pi.relay_priority, *peer_id, addr.clone()))
            })
            .min_by_key(|(priority, _, _)| *priority)
            .map(|(_, peer_id, addr)| (peer_id, addr));
        candidate
    }

    pub(crate) fn on_relay_reserving(&self, peer_id: &PeerId, listener_id: ListenerId) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        if let Some(info) = peers.get_mut(peer_id) {
            info.relay_reservation = Some(listener_id);
        }
    }

    /// Moves a relay to the back, so the next attempt tries another relay first.
    pub(crate) fn deprioritize_relay(&self, peer_id: &PeerId) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        if let Some(info) = peers.get_mut(peer_id) {
            info.relay_priority = next_relay_priority();
        }
    }

    /// Returns true if the closed listener was a relay reservation.
    pub(crate) fn on_relay_listener_closed(&self, listener_id: ListenerId) -> bool {
        let Some(mut peers) = self.peers_lock() else {
            return false;
        };
        let Some(peer_id) = peers
            .iter()
            .find(|(_, pi)| pi.relay_reservation == Some(listener_id))
            .map(|(peer_id, _)| *peer_id)
        else {
            return false;
        };
        if let Some(info) = peers.get_mut(&peer_id) {
            info.relay_reservation = None;
            info.relay_priority = next_relay_priority();
            if info.is_unused() {
                peers.remove(&peer_id);
            }
        }
        true
    }

    /// Registers the peer as an antenna peer (also confirms a DHT candidate).
    pub(crate) fn add_antenna_peer(&self, peer_id: PeerId) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        peers
            .entry(peer_id)
            .and_modify(|pi| pi.is_confirmed_antenna = true)
            .or_default();
    }

    pub(crate) fn remove_peer(&self, peer_id: &PeerId) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        peers.remove(peer_id);
    }

    pub(crate) fn is_antenna_peer(&self, peer_id: &PeerId) -> bool {
        let Some(peers) = self.peers_lock() else {
            return false;
        };
        peers.get(peer_id).is_some_and(|pi| pi.is_confirmed_antenna)
    }

    pub(crate) fn contains(&self, peer_id: &PeerId) -> bool {
        let Some(peers) = self.peers_lock() else {
            return false;
        };
        peers.contains_key(peer_id)
    }

    /// Rate limiter used as an access check by the relay server. // TODO : Use for relay servers
    /// Returning false makes the relay deny the reservation or the circuit.
    /// Returning true if peer is truly an antenna peer.
    pub(crate) fn relay_access_check(
        &self,
        peer_id: PeerId,
        _addr: &Multiaddr,
        _now: Instant,
    ) -> bool {
        self.is_antenna_peer(&peer_id)
    }

    pub(crate) fn has_sent_ask_peer_info(&self, peer_id: &PeerId) -> bool {
        let Some(peers) = self.peers_lock() else {
            return false;
        };
        peers
            .get(peer_id)
            .map(|pi| pi.has_sent_ask_peer_info)
            .unwrap_or(false)
    }

    pub(crate) fn set_sent_ask_peer_info(&self, peer_id: &PeerId) -> anyhow::Result<()> {
        let Some(mut peers) = self.peers_lock() else {
            anyhow::bail!("Could not access the peers");
        };
        peers
            .get_mut(peer_id)
            .ok_or_else(|| anyhow::anyhow!("Peer is not contained in data structure"))?
            .has_sent_ask_peer_info = true;
        Ok(())
    }

    /// Allows asking the peer for its info again (for example after a failed connection).
    pub(crate) fn reset_sent_ask_peer_info(&self, peer_id: &PeerId) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        if let Some(info) = peers.get_mut(peer_id) {
            info.has_sent_ask_peer_info = false;
        }
    }

    pub(crate) fn set_peer_offline(&self, peer_id: &PeerId) {
        let Some(mut peers) = self.peers_lock() else {
            return;
        };
        if let Some(info) = peers.get_mut(peer_id) {
            info.is_offline = true;
            info.has_sent_ask_peer_info = false;
        }
    }

    pub(crate) fn is_peer_offline(&self, peer_id: &PeerId) -> bool {
        let Some(peers) = self.peers_lock() else {
            return false;
        };
        if let Some(info) = peers.get(peer_id) {
            return info.is_offline;
        }
        false
    }

    pub(crate) fn update_exposed_peer_info(
        &self,
        peer_id: &PeerId,
        peer_info: PeerInfo,
    ) -> anyhow::Result<()> {
        let Some(mut peers) = self.peers_lock() else {
            anyhow::bail!("Could not access the peers");
        };
        peers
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
        let peers = AntennaPeers::default();
        let antenna = PeerId::random();

        assert!(!peers.is_antenna_peer(&antenna));
    }

    #[test]
    fn antenna_peer_discovered() {
        let peers = AntennaPeers::default();
        let antenna = PeerId::random();
        let stranger = PeerId::random();

        peers.add_antenna_peer(antenna);
        assert!(peers.is_antenna_peer(&antenna));
        assert!(!peers.is_antenna_peer(&stranger));
    }

    #[test]
    fn peer_offline_status_lifecycle() {
        let peers = AntennaPeers::default();
        let antenna = PeerId::random();
        peers.add_antenna_peer(antenna);

        let conn_id = ConnectionId::new_unchecked(1);
        peers.connection_opened(antenna, conn_id, false);
        assert_eq!(
            peers.antenna_connection_status_change(&antenna),
            Some(PeerConnectionStatus::Direct)
        );

        peers.connection_closed(&antenna, &conn_id);
        assert_eq!(
            peers.antenna_connection_status_change(&antenna),
            Some(PeerConnectionStatus::Disconnected)
        );

        peers.set_peer_offline(&antenna);
        assert!(peers.is_peer_offline(&antenna));
        assert_eq!(
            peers.antenna_connection_status_change(&antenna),
            Some(PeerConnectionStatus::Offline)
        );

        // Reconnection resets is_offline and changes status back to Direct
        let new_conn_id = ConnectionId::new_unchecked(2);
        peers.connection_opened(antenna, new_conn_id, false);
        assert!(!peers.is_peer_offline(&antenna));
        assert_eq!(
            peers.antenna_connection_status_change(&antenna),
            Some(PeerConnectionStatus::Direct)
        );
    }
}
