use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::{AntennaBehaviour, AntennaBehaviourEvent};
use crate::core::components::profile::profile_component::ProfileComponent;
use crate::data::call_event_sink::CallEventSink;
use futures::StreamExt;
use libp2p::core::transport::ListenerId;
use libp2p::multiaddr::Protocol;
use libp2p::request_response::OutboundRequestId;
use libp2p::swarm::SwarmEvent;
use libp2p::PeerId;
use libp2p::{Multiaddr, Swarm};
use std::collections::{HashMap, HashSet};
use std::sync::Arc;
use tokio::sync::mpsc;

#[flutter_rust_bridge::frb(ignore)]
pub struct AntennaEngine {
    pub(crate) swarm: Swarm<AntennaBehaviour>,
    domain_cmd_rx: mpsc::UnboundedReceiver<AntennaDomainCommand>,
    pub(crate) event_sink: Arc<dyn CallEventSink>,

    listener_ids: Vec<ListenerId>,
    logged_listeners: HashSet<ListenerId>,

    pub(crate) profile: ProfileComponent,
    pub(crate) pending_direct_messages: HashMap<OutboundRequestId, (PeerId, String)>,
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
            profile: ProfileComponent::default(),
            pending_direct_messages: HashMap::new(),
        }
    }

    pub fn get_local_peer_id(&self) -> String {
        self.swarm.local_peer_id().to_string()
    }

    /// Listens on all available network interfaces.
    pub fn listen_default(&mut self) -> anyhow::Result<()> {
        let quic = self
            .swarm
            .listen_on("/ip4/0.0.0.0/udp/0/quic-v1".parse()?)?;
        let tcp = self.swarm.listen_on("/ip4/0.0.0.0/tcp/0".parse()?)?;
        let webrtc = self
            .swarm
            .listen_on("/ip4/0.0.0.0/udp/0/webrtc-direct".parse()?)?;

        self.listener_ids = vec![quic, tcp, webrtc];
        Ok(())
    }

    pub fn stop_listening(&mut self) -> anyhow::Result<()> {
        for listener_id in &self.listener_ids {
            self.swarm.remove_listener(*listener_id);
        }
        self.listener_ids.clear();
        Ok(())
    }

    /// Initiates the event loop for internal commands and swarm events.
    pub async fn run(mut self) {
        tracing::info!(peer = %self.swarm.local_peer_id(), "engine started");
        self.event_sink.emit(AntennaDomainEvent::Text(format!(
            "je suis: {}",
            self.swarm.local_peer_id()
        )));
        loop {
            tokio::select! {
                Some(cmd) = self.domain_cmd_rx.recv() => self.handle_command_event(cmd),
                swarm_event = self.swarm.select_next_some() => self.handle_swarm_event(swarm_event),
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
                connection_id,
                cause,
                num_established,
                ..
            } => {
                let cause = cause.map(tracing::field::display);
                if num_established == 0 {
                    tracing::debug!(peer = %peer_id, cause, "peer disconnected");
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
                connection_id,
                send_back_addr,
                error,
                ..
            } => tracing::trace!(
                id = %connection_id,
                address = %send_back_addr,
                %error,
                "incoming connection failed"
            ),
            SwarmEvent::OutgoingConnectionError {
                connection_id,
                peer_id,
                error,
            } => tracing::debug!(
                id = %connection_id,
                peer = peer_id.map(tracing::field::display),
                %error,
                "outgoing connection failed"
            ),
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
            SwarmEvent::NewExternalAddrCandidate { .. } => {}
            SwarmEvent::ExternalAddrConfirmed { .. } => {}
            SwarmEvent::ExternalAddrExpired { .. } => {}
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
