use libp2p::core::transport::ListenerId;
use libp2p::{Multiaddr, PeerId};
use std::collections::HashMap;

/// Client side of the circuit relay: which Antenna relays we know and where we hold a reservation.
#[derive(Default)]
pub struct RelayComponent {
    /// Antenna peers with a public address that offer the relay service.
    candidates: Vec<(PeerId, Multiaddr)>,
    reservations: HashMap<ListenerId, PeerId>,
}

impl RelayComponent {
    pub fn add_candidate(&mut self, peer_id: PeerId, addr: Multiaddr) {
        match self.candidates.iter_mut().find(|(p, _)| *p == peer_id) {
            Some(entry) => entry.1 = addr,
            None => self.candidates.push((peer_id, addr)),
        }
    }

    pub fn remove_candidate(&mut self, peer_id: &PeerId) {
        self.candidates.retain(|(p, _)| p != peer_id);
    }

    pub fn needs_more(&self) -> bool {
        self.reservations.len() < 64
    }

    /// First candidate that we don't already hold a reservation on.
    pub fn next_candidate(&self) -> Option<(PeerId, Multiaddr)> {
        self.candidates
            .iter()
            .find(|(p, _)| !self.reservations.values().any(|r| r == p))
            .cloned()
    }

    pub fn on_reserving(&mut self, listener_id: ListenerId, peer_id: PeerId) {
        self.reservations.insert(listener_id, peer_id);
    }

    /// Moves a candidate to the back, so the next attempt tries another relay first.
    pub fn deprioritize(&mut self, peer_id: &PeerId) {
        if let Some(pos) = self.candidates.iter().position(|(p, _)| p == peer_id) {
            let entry = self.candidates.remove(pos);
            self.candidates.push(entry);
        }
    }

    /// Returns true if the closed listener was a relay reservation.
    pub fn on_listener_closed(&mut self, listener_id: ListenerId) -> bool {
        match self.reservations.remove(&listener_id) {
            Some(peer_id) => {
                self.deprioritize(&peer_id);
                true
            }
            None => false,
        }
    }
}
