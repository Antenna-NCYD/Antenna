use libp2p::core::transport::PortUse;
use libp2p::core::upgrade::DeniedUpgrade;
use libp2p::core::Endpoint;
use libp2p::swarm::behaviour::FromSwarm;
use libp2p::swarm::handler::{ConnectionEvent, FullyNegotiatedInbound, FullyNegotiatedOutbound};
use libp2p::swarm::{
    ConnectionDenied, ConnectionHandlerEvent, ConnectionId, NetworkBehaviour, NotifyHandler,
    SubstreamProtocol, THandler, THandlerInEvent, THandlerOutEvent, ToSwarm,
};
use libp2p::{Multiaddr, PeerId};
use std::collections::{HashMap, HashSet, VecDeque};
use std::convert::Infallible;
use std::task::{Context, Poll, Waker};

/// Maximum number of antenna peers for which we keep the connections alive.
pub const MAX_KEPT_ALIVE_PEERS: usize = 20;

/// Keeps the connections of a limited number of (antenna) peers open, regardless of other protocols' activity.
pub(crate) struct KeepAliveBehaviour {
    max_peers: usize,

    kept: VecDeque<PeerId>,
    connections: HashMap<PeerId, HashSet<ConnectionId>>,
    pending: VecDeque<ToSwarm<KeepAliveEvent, bool>>,
    offline_check: HashSet<PeerId>,

    waker: Option<Waker>,
}

impl Default for KeepAliveBehaviour {
    fn default() -> Self {
        Self::new(MAX_KEPT_ALIVE_PEERS)
    }
}

impl KeepAliveBehaviour {
    pub fn new(max_peers: usize) -> Self {
        Self {
            max_peers,

            kept: VecDeque::new(),
            connections: HashMap::new(),
            pending: VecDeque::new(),
            offline_check: HashSet::new(),

            waker: None,
        }
    }

    pub fn is_kept_alive(&self, peer_id: &PeerId) -> bool {
        self.kept.contains(peer_id)
    }

    pub fn kept_alive_count(&self) -> usize {
        self.kept.len()
    }

    pub fn is_offline_check(&self, peer_id: &PeerId) -> bool {
        self.offline_check.contains(peer_id)
    }

    /// Keeps the connections of a connected peer open. If there is no slot left,
    /// the peer that has been kept the longest is released.
    pub fn keep_alive(&mut self, peer_id: PeerId) -> Option<PeerId> {
        if self.max_peers == 0 || !self.connections.contains_key(&peer_id) {
            return None;
        }
        if self.kept.contains(&peer_id) {
            return None;
        }
        // `evicted` just means that the selected peer may be prone to be disconnected.
        // However, it does not guarantee that the peer will be disconnected; in theory, if there's ongoing communication,
        // the peer may still be kept alive by going back into the data structure.
        let evicted = if self.kept.len() >= self.max_peers {
            self.kept.pop_front()
        } else {
            None
        };
        if let Some(evicted) = evicted {
            self.notify(&evicted, false);
        }
        self.kept.push_back(peer_id);
        self.notify(&peer_id, true);
        evicted
    }

    pub fn add_offline_check(&mut self, peer_id: PeerId) {
        self.offline_check.insert(peer_id);
    }

    /// The connections of the peer are no longer kept open by this behavior.
    pub fn release(&mut self, peer_id: &PeerId) {
        if let Some(index) = self.kept.iter().position(|p| p == peer_id) {
            self.kept.remove(index);
            self.notify(peer_id, false);
        }
    }

    fn notify(&mut self, peer_id: &PeerId, keep_alive: bool) {
        let Some(connections) = self.connections.get(peer_id) else {
            return;
        };
        for connection_id in connections {
            self.pending.push_back(ToSwarm::NotifyHandler {
                peer_id: *peer_id,
                handler: NotifyHandler::One(*connection_id),
                event: keep_alive,
            });
        }
        if let Some(waker) = self.waker.take() {
            waker.wake();
        }
    }

    /// Checks if the connection is from an offline check.
    /// If it is, it will immediately send a disconnect event.
    fn disconnect_event_if_online_check(&mut self, peer: &PeerId) -> bool {
        if self.is_offline_check(peer) && self.offline_check.remove(peer) {
            self.pending
                .push_back(ToSwarm::GenerateEvent(KeepAliveEvent::DisconnectPeer {
                    peer_id: *peer,
                }));
            return true;
        }
        false
    }
}

#[derive(Debug)]
pub(crate) enum KeepAliveEvent {
    DisconnectPeer { peer_id: PeerId },
}

impl NetworkBehaviour for KeepAliveBehaviour {
    type ConnectionHandler = KeepAliveHandler;
    type ToSwarm = KeepAliveEvent;

    fn handle_established_inbound_connection(
        &mut self,
        _: ConnectionId,
        peer: PeerId,
        _: &Multiaddr,
        _: &Multiaddr,
    ) -> Result<THandler<Self>, ConnectionDenied> {
        Ok(KeepAliveHandler {
            keep_alive: if !self.is_offline_check(&peer) {
                self.is_kept_alive(&peer)
            } else {
                false
            },
        })
    }

    fn handle_established_outbound_connection(
        &mut self,
        _: ConnectionId,
        peer: PeerId,
        _: &Multiaddr,
        _: Endpoint,
        _: PortUse,
    ) -> Result<THandler<Self>, ConnectionDenied> {
        Ok(KeepAliveHandler {
            keep_alive: if !self.is_offline_check(&peer) {
                self.is_kept_alive(&peer)
            } else {
                false
            },
        })
    }

    fn on_swarm_event(&mut self, event: FromSwarm) {
        match event {
            FromSwarm::ConnectionEstablished(e) => {
                // If the established is from an offline check, it will immediately send a disconnect event.
                if self.disconnect_event_if_online_check(&e.peer_id) {
                    return;
                }

                self.connections
                    .entry(e.peer_id)
                    .or_default()
                    .insert(e.connection_id);
            }
            FromSwarm::ConnectionClosed(e) => {
                if let Some(connections) = self.connections.get_mut(&e.peer_id) {
                    connections.remove(&e.connection_id);
                    if connections.is_empty() {
                        self.connections.remove(&e.peer_id);
                        // A disconnected peer must not occupy a slot.
                        self.kept.retain(|p| *p != e.peer_id);
                    }
                }
            }
            FromSwarm::DialFailure(e) => {
                if let Some(peer) = e.peer_id {
                    // Attempt to remove from the set. Doesn't matter if it's there or not.
                    self.offline_check.remove(&peer);
                }
            }
            _ => {}
        }
    }

    fn on_connection_handler_event(
        &mut self,
        _: PeerId,
        _: ConnectionId,
        event: THandlerOutEvent<Self>,
    ) {
        match event {}
    }

    fn poll(
        &mut self,
        cx: &mut Context<'_>,
    ) -> Poll<ToSwarm<Self::ToSwarm, THandlerInEvent<Self>>> {
        if let Some(event) = self.pending.pop_front() {
            return Poll::Ready(event);
        }
        self.waker = Some(cx.waker().clone());
        Poll::Pending
    }
}

/// Handles no protocol, it only tells the swarm if the connection must stay open.
pub struct KeepAliveHandler {
    keep_alive: bool,
}

impl libp2p::swarm::ConnectionHandler for KeepAliveHandler {
    type FromBehaviour = bool;
    type ToBehaviour = Infallible;
    type InboundProtocol = DeniedUpgrade;
    type OutboundProtocol = DeniedUpgrade;
    type InboundOpenInfo = ();
    type OutboundOpenInfo = ();

    fn listen_protocol(&self) -> SubstreamProtocol<Self::InboundProtocol> {
        SubstreamProtocol::new(DeniedUpgrade, ())
    }

    fn connection_keep_alive(&self) -> bool {
        self.keep_alive
    }

    fn poll(
        &mut self,
        _: &mut Context<'_>,
    ) -> Poll<ConnectionHandlerEvent<Self::OutboundProtocol, (), Self::ToBehaviour>> {
        Poll::Pending
    }

    fn on_behaviour_event(&mut self, keep_alive: Self::FromBehaviour) {
        self.keep_alive = keep_alive;
    }

    fn on_connection_event(
        &mut self,
        event: ConnectionEvent<Self::InboundProtocol, Self::OutboundProtocol>,
    ) {
        match event {
            ConnectionEvent::FullyNegotiatedInbound(FullyNegotiatedInbound {
                protocol, ..
            }) => match protocol {},
            ConnectionEvent::FullyNegotiatedOutbound(FullyNegotiatedOutbound {
                protocol, ..
            }) => match protocol {},
            _ => {}
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use libp2p::core::ConnectedPoint;
    use libp2p::swarm::behaviour::ConnectionEstablished;
    use libp2p::swarm::{DialError, DialFailure};

    fn connect(behaviour: &mut KeepAliveBehaviour, peer_id: PeerId, id: usize) {
        let endpoint = ConnectedPoint::Dialer {
            address: Multiaddr::empty(),
            role_override: Endpoint::Dialer,
            port_use: PortUse::Reuse,
        };
        behaviour.on_swarm_event(FromSwarm::ConnectionEstablished(ConnectionEstablished {
            peer_id,
            connection_id: ConnectionId::new_unchecked(id),
            endpoint: &endpoint,
            failed_addresses: &[],
            other_established: 0,
        }));
    }

    fn dial_error(behaviour: &mut KeepAliveBehaviour, peer_id: PeerId, dial_error: &DialError) {
        behaviour.on_swarm_event(FromSwarm::DialFailure(DialFailure {
            peer_id: Some(peer_id),
            error: dial_error,
            connection_id: ConnectionId::new_unchecked(0),
        }));
    }

    #[test]
    fn replaces_oldest_when_full() {
        let mut behaviour = KeepAliveBehaviour::new(2);
        let (a, b, c) = (PeerId::random(), PeerId::random(), PeerId::random());
        for (i, p) in [a, b, c].into_iter().enumerate() {
            connect(&mut behaviour, p, i);
        }

        assert_eq!(behaviour.keep_alive(a), None);
        assert_eq!(behaviour.keep_alive(b), None);
        assert_eq!(behaviour.keep_alive(c), Some(a));
        assert!(!behaviour.is_kept_alive(&a));
        assert!(behaviour.is_kept_alive(&b));
        assert!(behaviour.is_kept_alive(&c));
        assert_eq!(behaviour.kept_alive_count(), 2);
    }

    #[test]
    fn ignores_disconnected_peer_and_duplicates() {
        let mut behaviour = KeepAliveBehaviour::new(2);
        let a = PeerId::random();

        assert_eq!(behaviour.keep_alive(a), None);
        assert!(!behaviour.is_kept_alive(&a));

        connect(&mut behaviour, a, 0);
        behaviour.keep_alive(a);
        behaviour.keep_alive(a);
        assert_eq!(behaviour.kept_alive_count(), 1);

        behaviour.release(&a);
        assert!(!behaviour.is_kept_alive(&a));
    }

    #[test]
    fn disconnect_event_if_online_check_after_connection() {
        let mut behaviour = KeepAliveBehaviour::new(2);
        let a = PeerId::random();
        let b = PeerId::random();

        connect(&mut behaviour, a, 0);
        behaviour.keep_alive(a);
        behaviour.add_offline_check(b);

        assert!(behaviour.offline_check.contains(&b));
        connect(&mut behaviour, b, 1);

        assert!(!behaviour.is_kept_alive(&b));

        // We expect a disconnect event for peer b
        assert!(behaviour.pending.iter().any(|event| {
            matches!(
                event,
                ToSwarm::GenerateEvent(KeepAliveEvent::DisconnectPeer { peer_id }) if *peer_id == b
            )
        }));
        // The offline check should have been removed.
        assert!(!behaviour.offline_check.contains(&b));
        assert!(behaviour.is_kept_alive(&a));
    }

    #[test]
    fn disconnect_event_if_online_check_after_dial_error() {
        let mut behaviour = KeepAliveBehaviour::new(2);
        let a = PeerId::random();
        let b = PeerId::random();

        connect(&mut behaviour, a, 0);
        behaviour.keep_alive(a);
        behaviour.add_offline_check(b);

        assert!(behaviour.offline_check.contains(&b));
        let transport_dial_error = DialError::Transport(Vec::new());
        dial_error(&mut behaviour, b, &transport_dial_error);

        assert!(!behaviour.is_kept_alive(&b));

        // We expect no disconnect event for peer b (since there's no connection)
        assert!(!behaviour.pending.iter().any(|event| {
            matches!(
                event,
                ToSwarm::GenerateEvent(KeepAliveEvent::DisconnectPeer { peer_id }) if *peer_id == b
            )
        }));
        // The offline check should have been removed.
        assert!(!behaviour.offline_check.contains(&b));
        assert!(behaviour.is_kept_alive(&a));
    }
}
