use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::{AntennaBehaviour, AntennaBehaviourEvent, IPFS};
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::core::components::profile::profile_component::ProfileComponent;
use crate::core::components::relay::relay_component::RelayComponent;
use crate::data::call_event_sink::CallEventSink;
use futures::StreamExt;
use libp2p::autonat::NatStatus;
use libp2p::core::transport::ListenerId;
use libp2p::multiaddr::Protocol;
use libp2p::swarm::{DialError, ListenError, SwarmEvent};
use libp2p::{mdns, Multiaddr, Swarm};
use std::collections::HashSet;
use std::sync::Arc;
use std::time::Duration;
use tokio::sync::mpsc;

#[flutter_rust_bridge::frb(ignore)]
pub struct AntennaEngine {
    pub(crate) swarm: Swarm<AntennaBehaviour>,
    domain_cmd_rx: mpsc::UnboundedReceiver<AntennaDomainCommand>,
    pub(crate) event_sink: Arc<dyn CallEventSink>,

    listener_ids: Vec<ListenerId>,
    logged_listeners: HashSet<ListenerId>,

    pub(crate) is_bootstrapped: bool,
    pub(crate) providers_dirty: bool,
    is_external_discovery_enabled: bool,
    pub(crate) nat_status: NatStatus,

    pub(crate) profile: ProfileComponent,
    pub(crate) relay: RelayComponent,
}

impl AntennaEngine {
    pub fn new(
        swarm: Swarm<AntennaBehaviour>,
        domain_cmd_rx: mpsc::UnboundedReceiver<AntennaDomainCommand>,
        event_sink: Arc<dyn CallEventSink>,
    ) -> Self {
        Self {
            swarm,
            domain_cmd_rx,
            event_sink,

            listener_ids: Vec::new(),
            logged_listeners: HashSet::new(),

            is_bootstrapped: false,
            providers_dirty: false,
            is_external_discovery_enabled: false, // TODO : Determine default value. Stays false to simplify tests?
            nat_status: NatStatus::Unknown,

            profile: ProfileComponent::default(),
            relay: RelayComponent::default(),
        }
    }

    pub fn get_local_peer_id(&self) -> String {
        self.swarm.local_peer_id().to_string()
    }

    /// Listens on all available network interfaces.
    pub fn listen_default(&mut self) -> anyhow::Result<()> {
        let quic_ipv4 = self
            .swarm
            .listen_on("/ip4/0.0.0.0/udp/0/quic-v1".parse()?)?;
        let quic_ipv6 = self.swarm.listen_on("/ip6/::/udp/0/quic-v1".parse()?)?;
        let tcp_ipv4 = self.swarm.listen_on("/ip4/0.0.0.0/tcp/0".parse()?)?;
        let tcp_ipv6 = self.swarm.listen_on("/ip6/::/tcp/0".parse()?)?;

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

    pub fn toggle_local_discovery(&mut self, trigger: bool) {
        if trigger && !self.is_local_discovery_enabled() {
            let mdns = Some(
                mdns::tokio::Behaviour::new(mdns::Config::default(), *self.swarm.local_peer_id())
                    .unwrap(),
            );
            self.swarm.behaviour_mut().mdns = mdns.into();
        } else if !trigger {
            self.swarm.behaviour_mut().mdns = None.into();
        }
    }
    pub fn is_local_discovery_enabled(&self) -> bool {
        self.swarm.behaviour().mdns.is_enabled()
    }

    pub fn enable_external_discovery(&mut self) {
        // TODO: If the discovery is enabled during runtime, we need to do the cleanup.
        // Right now, it just assumes that we haven't started the antenna engine.
        self.is_external_discovery_enabled = true;
    }
    pub fn disable_external_discovery(&mut self) {
        // TODO: If the discovery is disabled during runtime, we need to do the cleanup.
        // Right now, it just assumes that we haven't started the antenna engine.
        self.is_external_discovery_enabled = false;
    }
    pub fn is_external_discovery_enabled(&self) -> bool {
        self.is_external_discovery_enabled
    }

    /// Initiates a connection to the public IPFS node.
    /// If successful, it should trigger RoutingUpdated event for kademlia.
    pub fn dial_dht(&mut self) -> anyhow::Result<()> {
        let mut dialed = false;
        if !self.is_external_discovery_enabled() {
            return Err(anyhow::anyhow!("external discovery is disabled"));
        }
        for node in IPFS {
            if let Ok(addr) = node.parse::<Multiaddr>() {
                let _bla = addr.to_string();
                tracing::debug!("DHT dialing {}", addr);
                dialed |= self.swarm.dial(addr).is_ok();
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
                1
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
        loop {
            tokio::select! {
                Some(cmd) = self.domain_cmd_rx.recv() => self.handle_command_event(cmd),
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
                    } else {
                        let _ = self.dial_dht();
                    }
                }
                _ = reservation_tick.tick() => self.ensure_reservation(),
            }
        }
    }

    /// Holds reservations on known Antenna relays, so peers behind a NAT can be reached through them.
    /// Once a reservation is accepted, the swarm confirms the `/p2p-circuit` address itself.
    pub(crate) fn ensure_reservation(&mut self) {
        while self.relay.needs_more() {
            let Some((peer_id, addr)) = self.relay.next_candidate() else {
                return;
            };
            match self.swarm.listen_on(addr.with(Protocol::P2pCircuit)) {
                Ok(listener_id) => self.relay.on_reserving(listener_id, peer_id),
                Err(_) => {
                    self.relay.deprioritize(&peer_id);
                    return;
                }
            }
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
            } => {
                tracing::debug!("ConnectionEstablished: peer_id: ${},", peer_id);
                if num_established.get() == 1 {
                    tracing::debug!(
                        peer = %peer_id,
                        address = %endpoint.get_remote_address(),
                        "peer connected"
                    );
                } else {
                    tracing::trace!(peer = %peer_id, id = %connection_id, "extra connection established");
                }
            }
            SwarmEvent::ConnectionClosed {
                peer_id,
                num_established,
                connection_id,
                cause,
                ..
            } => {
                let cause = cause.map(tracing::field::display);

                if num_established == 0 {
                    self.relay.remove_candidate(&peer_id);
                    tracing::debug!(peer = %peer_id, cause, "peer disconnected");
                } else {
                    tracing::trace!(peer = %peer_id, id = %connection_id, cause, "extra connection closed");
                }
            }
            SwarmEvent::IncomingConnection { send_back_addr, .. } => {
                tracing::debug!("IncomingConnection: ${}", send_back_addr)
            }
            SwarmEvent::IncomingConnectionError {
                peer_id,
                error,
                connection_id,
                send_back_addr,
                ..
            } => {
                tracing::debug!(
                    id = %connection_id,
                    address = %send_back_addr,
                    %error,
                    "incoming connection failed"
                );
                if peer_id.is_none() {
                    return;
                }
                let peer_id = peer_id.unwrap();
                if !AntennaPeers::is_antenna_peer(&peer_id) {
                    return;
                }
                tracing::debug!("IncomingConnectionError: {}", error);
                match error {
                    ListenError::Transport(..) => {
                        // The transport supports none of the multiaddresses
                        // or maybe the peer went awol
                        // AntennaPeers::remove_peer_for(&peer_id);
                        // self.swarm.close_connection(connection_id);
                        // self.swarm.disconnect_peer_id(peer_id).unwrap_or(());
                    }
                    _ => {}
                }
            }
            SwarmEvent::OutgoingConnectionError {
                peer_id,
                error,
                connection_id,
            } => {
                tracing::debug!(
                    id = %connection_id,
                    peer = peer_id.map(tracing::field::display),
                    %error,
                    "outgoing connection failed"
                );
                if peer_id.is_none() {
                    return;
                }
                let peer_id = peer_id.unwrap();
                if !AntennaPeers::is_antenna_peer(&peer_id) {
                    return;
                }
                tracing::debug!("OutgoingConnectionError: {}", error);
                match error {
                    DialError::Transport(..) => {
                        // The transport supports none of the multiaddresses
                        // or maybe the peer went awol
                        // AntennaPeers::remove_peer_for(&peer_id);
                        // self.swarm.close_connection(connection_id);
                        // self.swarm.disconnect_peer_id(peer_id).unwrap_or(());
                    }
                    _ => {}
                }
            }
            SwarmEvent::NewListenAddr {
                listener_id,
                address,
            } => self.log_first_listen_address(listener_id, &address),
            SwarmEvent::ExpiredListenAddr { .. } => {}
            SwarmEvent::ListenerClosed {
                reason,
                listener_id,
                ..
            } => {
                tracing::debug!(?reason, "listener closed");
                if self.relay.on_listener_closed(listener_id) {
                    self.ensure_reservation();
                }
            }
            SwarmEvent::ListenerError { error, .. } => tracing::warn!(%error, "listener error"),
            SwarmEvent::Dialing { .. } => {}
            SwarmEvent::NewExternalAddrCandidate { address } => {
                self.swarm.add_external_address(address);
            }
            SwarmEvent::ExternalAddrConfirmed { address, .. } => {
                self.on_external_addr_confirmed(&address);
                self.providers_dirty = true;
            }
            SwarmEvent::ExternalAddrExpired { address, .. } => {
                self.on_external_addr_expired(&address);
                self.providers_dirty = true;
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
