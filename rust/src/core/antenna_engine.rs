use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::{AntennaBehaviour, AntennaBehaviourEvent, IPFS};
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::core::components::profile::profile_component::ProfileComponent;
use crate::data::call_event_sink::CallEventSink;
use anyhow::Context;
use futures::StreamExt;
use libp2p::autonat::NatStatus;
use libp2p::core::transport::ListenerId;
use libp2p::multiaddr::Protocol;
use libp2p::request_response::OutboundRequestId;
use libp2p::swarm::SwarmEvent;
use libp2p::{mdns, Multiaddr, PeerId, Swarm};
use std::collections::{HashMap, HashSet};
use std::sync::Arc;
use std::time::{Duration, Instant};
use tokio::sync::{mpsc, oneshot};

const RECONNECT_INTERVAL: Duration = Duration::from_secs(30);
const PROFILE_RETRY_INTERVAL: Duration = Duration::from_secs(30);

#[flutter_rust_bridge::frb(ignore)]
pub type CommandReply = oneshot::Sender<anyhow::Result<()>>;

#[flutter_rust_bridge::frb(ignore)]
pub struct AntennaEngine {
    pub(crate) swarm: Swarm<AntennaBehaviour>,
    pub(crate) peers: AntennaPeers,
    domain_cmd_rx: mpsc::UnboundedReceiver<(AntennaDomainCommand, CommandReply)>,
    pub(crate) event_sink: Arc<dyn CallEventSink>,

    listener_ids: Vec<ListenerId>,
    logged_listeners: HashSet<ListenerId>,

    pub(crate) is_bootstrapped: bool,
    pub(crate) providers_dirty: bool,
    is_external_discovery_enabled: bool,
    pub(crate) nat_status: NatStatus,
    started_at: Instant,

    pub(crate) profile: ProfileComponent,

    // FIXME : Remove that!
    pub(crate) pending_direct_messages: HashMap<OutboundRequestId, (PeerId, String)>,
}

impl AntennaEngine {
    pub fn new(
        swarm: Swarm<AntennaBehaviour>,
        peers: AntennaPeers,
        domain_cmd_rx: mpsc::UnboundedReceiver<(AntennaDomainCommand, CommandReply)>,
        event_sink: Arc<dyn CallEventSink>,
    ) -> Self {
        Self {
            swarm,
            peers,
            domain_cmd_rx,
            event_sink,

            listener_ids: Vec::new(),
            logged_listeners: HashSet::new(),

            is_bootstrapped: false,
            providers_dirty: false,
            is_external_discovery_enabled: false, // TODO : Determine default value. Stays false to simplify tests?
            nat_status: NatStatus::Unknown,
            started_at: Instant::now(),

            profile: ProfileComponent::default(),
            pending_direct_messages: HashMap::new(),
        }
    }

    pub fn get_local_peer_id(&self) -> String {
        self.swarm.local_peer_id().to_string()
    }

    /// Listens on all available network interfaces.
    pub fn listen_default(&mut self) -> anyhow::Result<()> {
        let quic_ipv4 = self
            .swarm
            .listen_on("/ip4/0.0.0.0/udp/0/quic-v1".parse()?)
            .context("listening on QUIC (IPv4)")?;
        let quic_ipv6 = self
            .swarm
            .listen_on("/ip6/::/udp/0/quic-v1".parse()?)
            .context("listening on QUIC (IPv6)")?;
        let tcp_ipv4 = self
            .swarm
            .listen_on("/ip4/0.0.0.0/tcp/0".parse()?)
            .context("listening on TCP (IPv4)")?;
        let tcp_ipv6 = self
            .swarm
            .listen_on("/ip6/::/tcp/0".parse()?)
            .context("listening on TCP (IPv6)")?;

        self.listener_ids = vec![quic_ipv4, quic_ipv6, tcp_ipv4, tcp_ipv6];
        Ok(())
    }

    pub fn stop_listening(&mut self) -> anyhow::Result<()> {
        for listener_id in &self.listener_ids {
            self.swarm.remove_listener(*listener_id);
        }
        self.listener_ids.clear();
        Ok(())
    }

    pub fn close_all_connections(&mut self) -> anyhow::Result<()> {
        let peers = self.swarm.connected_peers().cloned().collect::<Vec<_>>();

        for peer in peers {
            self.swarm.behaviour_mut().keep_alive.release(&peer);
            self.swarm.disconnect_peer_id(peer).unwrap_or_else(|_| {
                tracing::warn!("could not disconnect peer");
            });
        }
        Ok(())
    }

    pub fn toggle_local_discovery(&mut self, trigger: bool) {
        if trigger && !self.is_local_discovery_enabled() {
            match mdns::tokio::Behaviour::new(mdns::Config::default(), *self.swarm.local_peer_id())
            {
                Ok(mdns) => self.swarm.behaviour_mut().mdns = Some(mdns).into(),
                Err(err) => tracing::warn!(%err, "could not enable local discovery"),
            }
        } else if !trigger {
            self.swarm.behaviour_mut().mdns = None.into();
        }
    }
    pub fn is_local_discovery_enabled(&self) -> bool {
        self.swarm.behaviour().mdns.is_enabled()
    }

    pub fn toggle_external_discovery(&mut self, trigger: bool) {
        if trigger && !self.is_external_discovery_enabled() {
            self.swarm.behaviour_mut().kademlia =
                Some(AntennaBehaviour::make_kademlia(self.swarm.local_peer_id())).into();

            // Reset bootstrap and dial DHT
            self.is_bootstrapped = false;
            if let Err(err) = self.dial_dht() {
                tracing::warn!(%err, "DHT dial failed");
            }
        } else if !trigger {
            self.swarm.behaviour_mut().kademlia = None.into();
        }
    }
    pub fn is_external_discovery_enabled(&self) -> bool {
        self.swarm.behaviour().kademlia.is_enabled()
    }

    /// Initiates a connection to the public IPFS node.
    /// If successful, it should trigger RoutingUpdated event for kademlia.
    pub fn dial_dht(&mut self) -> anyhow::Result<()> {
        let mut dialed = false;
        if !self.is_external_discovery_enabled() {
            return Err(anyhow::anyhow!("external discovery is disabled"));
        }
        for node in IPFS {
            match node.parse::<Multiaddr>() {
                Ok(addr) => {
                    tracing::debug!("DHT dialing {}", addr);
                    match self.swarm.dial(addr) {
                        Ok(()) => dialed = true,
                        Err(err) => tracing::debug!(node, %err, "DHT bootstrap dial failed"),
                    }
                }
                Err(err) => tracing::warn!(node, %err, "invalid DHT bootstrap address"),
            }
        }
        if dialed {
            Ok(())
        } else {
            Err(anyhow::anyhow!("no bootstrap node could be dialed"))
        }
    }

    /// Initiates the event loop for internal commands and swarm events.
    pub async fn run(mut self) {
        tracing::info!(peer = %self.swarm.local_peer_id(), "engine started");
        self.event_sink.emit(AntennaDomainEvent::Text(format!(
            "je suis: {}",
            self.swarm.local_peer_id()
        )));
        // TODO : Should have an option to disable discovery from external peers. Something like "enable local discovery only"?
        // TODO : For now we search for all peers in the DHT, but in the future we should be able to filter by antenna id/peerid, so this will disappear and won't be able to "globally" discover peers that way.
        let mut discovery_tick = tokio::time::interval(Duration::from_secs(
            if cfg!(feature = "dht_integration_tests") {
                2
            } else {
                60
            },
        ));
        discovery_tick.set_missed_tick_behavior(tokio::time::MissedTickBehavior::Delay);
        let mut publish_tick = tokio::time::interval(Duration::from_secs(
            if cfg!(feature = "dht_integration_tests") {
                1
            } else {
                15
            },
        ));
        publish_tick.set_missed_tick_behavior(tokio::time::MissedTickBehavior::Delay);
        let mut reservation_tick = tokio::time::interval(Duration::from_secs(30));
        reservation_tick.set_missed_tick_behavior(tokio::time::MissedTickBehavior::Delay);
        let mut reconnect_tick = tokio::time::interval(RECONNECT_INTERVAL);
        reconnect_tick.set_missed_tick_behavior(tokio::time::MissedTickBehavior::Delay);
        let mut profile_tick = tokio::time::interval(PROFILE_RETRY_INTERVAL);
        profile_tick.set_missed_tick_behavior(tokio::time::MissedTickBehavior::Delay);
        loop {
            tokio::select! {
                command = self.domain_cmd_rx.recv() => match command {
                    Some((command, reply)) => self.handle_command(command, reply),
                    None => break,
                },
                swarm_event = self.swarm.select_next_some() => self.handle_swarm_event(swarm_event),
                _ = publish_tick.tick() => {
                    if self.providers_dirty && self.is_external_discovery_enabled() && self.is_bootstrapped {
                        self.providers_dirty = false;
                        self.publish_providers();
                    }
                }
                _ = discovery_tick.tick() => {
                    if !self.is_external_discovery_enabled() {continue;}
                    if self.is_bootstrapped {
                        self.discover_antenna_peers();
                    } else if let Err(err) = self.dial_dht() {
                        tracing::warn!(%err, "DHT dial failed");
                    }
                }
                _ = reservation_tick.tick() => self.ensure_reservation(),
                _ = reconnect_tick.tick() => self.reconnect_antenna_peers(),
                _ = profile_tick.tick() => self.request_missing_profiles(),
            }
        }
    }

    /// Holds reservations on relays, so peers that can't reach us directly (NAT, VPN) can do so through them.
    pub(crate) fn ensure_reservation(&mut self) {
        if !self.needs_relay() {
            return;
        }
        while self.peers.needs_more_relay_reservations() {
            let Some((peer_id, addr)) = self.peers.next_relay_candidate() else {
                return;
            };
            match self.swarm.listen_on(addr.with(Protocol::P2pCircuit)) {
                Ok(listener_id) => {
                    tracing::debug!(relay = %peer_id, "requesting relay reservation");
                    self.peers.on_relay_reserving(&peer_id, listener_id);
                }
                Err(err) => {
                    tracing::debug!(relay = %peer_id, %err, "relay reservation failed");
                    self.peers.deprioritize_relay(&peer_id);
                    return;
                }
            }
        }
    }

    /// AutoNAT needs some time to probe our addresses, so we wait a bit before assuming we are not reachable.
    fn needs_relay(&self) -> bool {
        match self.nat_status {
            NatStatus::Public(_) => false,
            NatStatus::Private => true,
            NatStatus::Unknown => self.started_at.elapsed() >= Duration::from_secs(60),
        }
    }

    /// Keeps the connections of a connected antenna peer open. If the limit is reached,
    /// the antenna peer that has been kept the longest is released (its connection idles out).
    pub(crate) fn keep_antenna_peer_alive(&mut self, peer_id: &PeerId) {
        if !self.peers.is_antenna_peer(peer_id) {
            return;
        }
        let was_kept = self.swarm.behaviour().keep_alive.is_kept_alive(peer_id);
        let released = self.swarm.behaviour_mut().keep_alive.keep_alive(*peer_id);
        if let Some(released) = released {
            tracing::debug!(peer = %released, "antenna peer released to make room");
        }
        if !was_kept && self.swarm.behaviour().keep_alive.is_kept_alive(peer_id) {
            tracing::debug!(peer = %peer_id, "keeping antenna peer connection alive");
        }
    }

    /// Reports to the app how an antenna peer is connected, only when it changed.
    pub(crate) fn report_peer_status(&mut self, peer_id: &PeerId) {
        if let Some(status) = self.peers.antenna_connection_status_change(peer_id) {
            tracing::debug!(
                "PeerConnectionStatusChanged: peer_id: ${}, status: {:?}",
                peer_id,
                status
            );
            self.event_sink
                .emit(AntennaDomainEvent::PeerConnectionStatusChanged {
                    peer_id: peer_id.to_string(),
                    status,
                });
        }
    }

    fn handle_command(&mut self, command: AntennaDomainCommand, reply: CommandReply) {
        let result = self.handle_command_event(command);
        if reply.send(result).is_err() {
            tracing::debug!("command result not delivered, caller stopped waiting");
        }
    }

    fn handle_swarm_event(&mut self, swarm_event: SwarmEvent<AntennaBehaviourEvent>) {
        match swarm_event {
            SwarmEvent::Behaviour(b_event) => self.handle_behavior_event(b_event),
            SwarmEvent::ConnectionEstablished {
                peer_id,
                connection_id,
                endpoint,
                num_established,
                ..
            } => self.handle_connection_established(
                &peer_id,
                connection_id,
                endpoint,
                num_established,
            ),
            SwarmEvent::ConnectionClosed {
                peer_id,
                num_established,
                connection_id,
                cause,
                ..
            } => self.handle_connection_closed(&peer_id, num_established, &connection_id, cause),
            SwarmEvent::IncomingConnection { send_back_addr, .. } => {
                tracing::trace!(address = %send_back_addr, "incoming connection")
            }
            SwarmEvent::IncomingConnectionError {
                error,
                connection_id,
                send_back_addr,
                ..
            } => self.handle_incoming_connection_error(error, connection_id, send_back_addr),
            SwarmEvent::OutgoingConnectionError {
                peer_id,
                error,
                connection_id,
            } => self.handle_outgoing_connection_error(peer_id, error, connection_id),
            SwarmEvent::NewListenAddr {
                listener_id,
                address,
            } => self.log_first_listen_address(listener_id, &address),
            SwarmEvent::ExpiredListenAddr { .. } => {}
            SwarmEvent::ListenerClosed {
                reason,
                listener_id,
                ..
            } => self.handle_listener_closed(reason, listener_id),
            SwarmEvent::ListenerError { error, .. } => tracing::warn!(%error, "listener error"),
            SwarmEvent::Dialing { .. } => {}
            SwarmEvent::NewExternalAddrCandidate { address } => {
                self.handle_new_external_addr_candidate(address)
            }
            SwarmEvent::ExternalAddrConfirmed { address, .. } => {
                self.handle_external_addr_confirmed(&address)
            }
            SwarmEvent::ExternalAddrExpired { address, .. } => {
                self.handle_external_addr_expired(&address)
            }
            SwarmEvent::NewExternalAddrOfPeer { .. } => {}
            _ => {}
        }
    }

    /// A listener reports one address per network interface; only the first one is logged.
    fn log_first_listen_address(&mut self, listener_id: ListenerId, address: &Multiaddr) {
        if !self.logged_listeners.insert(listener_id) {
            return;
        }
        let mut transport = "unknown";
        let mut port = None;
        for protocol in address.iter() {
            match protocol {
                Protocol::Tcp(tcp_port) => {
                    transport = "tcp";
                    port = Some(tcp_port);
                }
                Protocol::Udp(udp_port) => port = Some(udp_port),
                Protocol::QuicV1 => transport = "quic",
                _ => {}
            }
        }
        tracing::info!(transport = %transport, port, "listening");
    }
}
