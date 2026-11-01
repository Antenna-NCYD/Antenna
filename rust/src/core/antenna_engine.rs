use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::{AntennaBehaviour, AntennaBehaviourEvent, IPFS};
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::core::components::profile::profile_component::ProfileComponent;
use crate::data::call_event_sink::CallEventSink;
use futures::StreamExt;
use libp2p::core::transport::ListenerId;
use libp2p::multiaddr::Protocol;
use libp2p::swarm::{DialError, ListenError, SwarmEvent};
use libp2p::{Multiaddr, Swarm};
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
    is_local_discovery_enabled: bool,
    is_external_discovery_enabled: bool,

    pub(crate) profile: ProfileComponent,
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
            is_local_discovery_enabled: true,
            is_external_discovery_enabled: false, // TODO : Determine default value. Stays false to simplify tests?

            profile: ProfileComponent::default(),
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
    pub fn enable_local_discovery(&mut self) {
        // TODO: If the discovery is enabled during runtime, we need to do the cleanup.
        // Right now, it just assumes that we haven't started the antenna engine.
        self.is_local_discovery_enabled = true;
    }
    pub fn disable_local_discovery(&mut self) {
        self.is_local_discovery_enabled = false;
    }
    pub fn is_local_discovery_enabled(&self) -> bool {
        // TODO: If the discovery is disabled during runtime, we need to do the cleanup.
        // Right now, it just assumes that we haven't started the antenna engine.
        self.is_local_discovery_enabled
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
            if cfg!(feature = "integration-tests") {
                1
            } else {
                60
            },
        ));
        loop {
            tokio::select! {
                Some(cmd) = self.domain_cmd_rx.recv() => self.handle_command_event(cmd),
                swarm_event = self.swarm.select_next_some() => self.handle_swarm_event(swarm_event),
                _ = discovery_tick.tick() => {
                    if !self.is_external_discovery_enabled() {continue;}
                    if self.is_bootstrapped {
                        self.discover_antenna_peers();
                    } else {
                        let _ = self.dial_dht();
                    }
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
                if num_established.get() == 1 {
                    tracing::debug!(
                        peer = %peer_id,
                        address = %endpoint.get_remote_address(),
                        "peer connected"
                    );
                } else {
                    tracing::trace!(peer = %peer_id, id = %connection_id, "extra connection established");
                }
                self.handle_connection_established(&peer_id)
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
                    tracing::debug!(peer = %peer_id, cause, "peer disconnected");

                    // TODO : One day we'll have too many of antenna's peer ids and we'll have to prune.
                    // We'll tend to not keep peers that have not sent us their peer info
                    if !AntennaPeers::has_sent_ask_peer_info(&peer_id) {
                        AntennaPeers::remove_peer_for(&peer_id);
                    }
                } else {
                    tracing::trace!(peer = %peer_id, id = %connection_id, cause, "extra connection closed");
                }
            }
            SwarmEvent::IncomingConnection {
                connection_id: _,
                local_addr: _,
                send_back_addr,
            } => self.handle_incoming_connection(send_back_addr),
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
                        AntennaPeers::remove_peer_for(&peer_id);
                        self.swarm.close_connection(connection_id);
                        self.swarm.disconnect_peer_id(peer_id).unwrap_or(());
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
                        AntennaPeers::remove_peer_for(&peer_id);
                        self.swarm.close_connection(connection_id);
                        self.swarm.disconnect_peer_id(peer_id).unwrap_or(());
                    }
                    _ => {}
                }
            }
            SwarmEvent::NewListenAddr {
                listener_id,
                address,
            } => self.log_first_listen_address(listener_id, &address),
            SwarmEvent::ExpiredListenAddr { .. } => {}
            SwarmEvent::ListenerClosed { reason, .. } => {
                tracing::debug!(?reason, "listener closed")
            }
            SwarmEvent::ListenerError { error, .. } => tracing::warn!(%error, "listener error"),
            SwarmEvent::Dialing { .. } => {}
            SwarmEvent::NewExternalAddrCandidate { address } => {
                // FIXME : Temporary measure to bypass local ip when executing test with dht in local network
                // it store into the hashset, so it's not a big deal.
                // TODO : Add a verification, something that indicated that we're running this in tests.
                self.swarm.add_external_address(address);
            }
            SwarmEvent::ExternalAddrConfirmed { .. } => {
                if self.is_external_discovery_enabled() {
                    self.publish_providers();
                }
            }
            SwarmEvent::ExternalAddrExpired { .. } => {
                if self.is_external_discovery_enabled {
                    self.publish_providers();
                }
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
                Protocol::WebRTCDirect => transport = "webrtc-direct",
                _ => {}
            }
        }
        tracing::info!(transport = %transport, port, "listening");
    }
}
