use crate::core::antenna_behavior::AntennaBehaviourEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::utils::net_utils::is_relayed_endpoint;
use libp2p::core::transport::ListenerId;
use libp2p::core::ConnectedPoint;
use libp2p::swarm::{ConnectionError, ConnectionId, DialError, ListenError};
use libp2p::{Multiaddr, PeerId};
use std::io::Error;
use std::num::NonZeroU32;

impl AntennaEngine {
    pub(crate) fn handle_behavior_event(&mut self, event: AntennaBehaviourEvent) {
        match event {
            AntennaBehaviourEvent::Mdns(e) => self.handle_mdns(e),
            AntennaBehaviourEvent::Identify(e) => self.handle_identify(e),
            AntennaBehaviourEvent::Signaling(e) => self.handle_signaling(e),
            AntennaBehaviourEvent::Gossipsub(e) => self.handle_gossipsub(e),
            AntennaBehaviourEvent::Kademlia(e) => self.handle_kademlia(e),
            AntennaBehaviourEvent::Dcutr(e) => self.handle_dcutr(e),
            AntennaBehaviourEvent::AutonatClient(e) => self.handle_autonat_client(e),
            AntennaBehaviourEvent::KeepAlive(e) => self.handle_keep_alive(e),
            _ => {}
        }
    }

    pub(crate) fn handle_connection_established(
        &mut self,
        peer_id: &PeerId,
        connection_id: ConnectionId,
        endpoint: ConnectedPoint,
        num_established: NonZeroU32,
    ) {
        let is_antenna: bool = self.peers.is_antenna_peer(&peer_id);
        if is_antenna {
            tracing::trace!("ConnectionEstablished: peer_id: ${},", peer_id);
        } else {
            tracing::debug!("ConnectionEstablished: peer_id: ${},", peer_id);
        }

        self.peers.connection_opened(
            *peer_id,
            connection_id,
            is_relayed_endpoint(&endpoint),
        );
        self.report_peer_status(peer_id);
        self.keep_antenna_peer_alive(peer_id);
        if num_established.get() == 1 {
            tracing::debug!(
                peer = %peer_id,
                address = %endpoint.get_remote_address(),
                "peer connected"
            );
        } else {
            if is_antenna {
                tracing::trace!(peer = %peer_id, id = %connection_id, "extra connection established");
            } else {
                tracing::debug!(peer = %peer_id, id = %connection_id, "extra connection established");
            }
        }
    }

    pub(crate) fn handle_connection_closed(
        &mut self,
        peer_id: &PeerId,
        num_established: u32,
        connection_id: &ConnectionId,
        cause: Option<ConnectionError>,
    ) {
        let cause = cause.map(tracing::field::display);

        self.peers.connection_closed(peer_id, connection_id);
        self.report_peer_status(peer_id);

        let is_antenna_peer = self.peers.is_antenna_peer(peer_id);

        if num_established == 0 {
            self.peers.remove_relay_candidate(peer_id);
            self.peers.reset_profile_requested(peer_id);
            if is_antenna_peer {
                tracing::trace!(peer = %peer_id, cause, "peer disconnected");
            } else {
                tracing::debug!(peer = %peer_id, cause, "peer disconnected");
            }
        } else {
            if is_antenna_peer {
                tracing::trace!(peer = %peer_id, id = %connection_id, cause, "extra connection closed");
            } else {
                tracing::debug!(peer = %peer_id, id = %connection_id, cause, "extra connection closed");
            }
        }
    }

    pub(crate) fn handle_incoming_connection_error(
        &mut self,
        peer_id: Option<PeerId>,
        error: ListenError,
        connection_id: ConnectionId,
        send_back_addr: Multiaddr,
    ) {

        let Some(peer_id) = peer_id else {
            return;
        };
        if !self.peers.is_antenna_peer(&peer_id) {
            tracing::debug!(
                id = %connection_id,
                address = %send_back_addr,
                %error,
                "incoming connection failed"
            );
        } else {
            tracing::trace!(
                id = %connection_id,
                address = %send_back_addr,
                %error,
                "incoming connection failed"
            );
        }
    }

    pub(crate) fn handle_outgoing_connection_error(
        &mut self,
        peer_id: Option<PeerId>,
        error: DialError,
        _connection_id: ConnectionId,
    ) {
        let Some(peer_id) = peer_id else {
            return;
        };
        // Remove DHT candidate so the next DHT lookup can retry this peer.
        self.peers.remove_discovery_candidate(&peer_id);
        if !self.peers.is_antenna_peer(&peer_id) {
            tracing::debug!(peer = %peer_id, %error, "outgoing connection error");
            return;
        }
        else {
            tracing::trace!(peer = %peer_id, %error, "outgoing connection error");
        }

        let was_offline_check = self
            .swarm
            .behaviour_mut()
            .keep_alive
            .remove_offline_check(&peer_id);

        if was_offline_check {
            // Confirmation that the peer is offline
            self.trigger_peer_offline(&peer_id);
        } else if matches!(error, DialError::Transport(..)) && !self.peers.is_peer_offline(&peer_id)
        {
            if self.swarm.is_connected(&peer_id) {
                // An open connection proves the peer is online
                tracing::trace!(peer = %peer_id, "ignoring failed dial, peer is connected");
                return;
            }

            // Peer might be offline. To check, we dial without keeping its connection.
            self.swarm
                .behaviour_mut()
                .keep_alive
                .add_offline_check(peer_id);

            if let Err(err) = self.swarm.dial(peer_id) {
                self.swarm
                    .behaviour_mut()
                    .keep_alive
                    .remove_offline_check(&peer_id);

                if matches!(err, DialError::DialPeerConditionFalse(_)) {
                    // Connected or already dialing: not proof that the peer is offline.
                    return;
                }

                tracing::trace!(peer = %peer_id, %err, "offline check dial failed");

                // Dial has failed, let's assume that the peer is offline.
                self.trigger_peer_offline(&peer_id);
            }
        }
    }

    fn trigger_peer_offline(&mut self, peer_id: &PeerId) {
        self.peers.set_peer_offline(peer_id);
        self.report_peer_status(peer_id);

        // There are remaining "active" connections that are just going to fail.
        // It should trigger `SwarmEvent::ConnectionClosed` which also calls `self.report_peer_status(&peer_id);`
        let _ = self.swarm.disconnect_peer_id(*peer_id);
    }

    pub(crate) fn handle_listener_closed(
        &mut self,
        reason: Result<(), Error>,
        listener_id: ListenerId,
    ) {
        tracing::debug!(?reason, "listener closed");
        if self.peers.on_relay_listener_closed(listener_id) {
            self.ensure_reservation();
        }
    }

    pub(crate) fn handle_new_external_addr_candidate(&mut self, address: Multiaddr) {
        // Not trusted until AutoNAT confirmed that it is reachable.
        tracing::debug!(%address, "external address candidate");
    }

    pub(crate) fn handle_external_addr_confirmed(&mut self, address: &Multiaddr) {
        tracing::debug!(%address, "external address confirmed");
        self.on_external_addr_confirmed(address);
        self.providers_dirty = true;
    }

    pub(crate) fn handle_external_addr_expired(&mut self, address: &Multiaddr) {
        tracing::debug!(%address, "external address expired");
        self.on_external_addr_expired(address);
        self.providers_dirty = true;
    }
}
