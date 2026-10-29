use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::{AntennaBehaviour, AntennaBehaviourEvent, PUBLIC_IPFS};
use crate::core::components::profile::profile_component::ProfileComponent;
use crate::data::call_event_sink::CallEventSink;
use futures::StreamExt;
use libp2p::core::transport::ListenerId;
use libp2p::swarm::SwarmEvent;
use libp2p::{Multiaddr, Swarm};
use std::sync::Arc;
use tokio::sync::mpsc;

#[flutter_rust_bridge::frb(ignore)]
pub struct AntennaEngine {
    pub(crate) swarm: Swarm<AntennaBehaviour>,
    domain_cmd_rx: mpsc::UnboundedReceiver<AntennaDomainCommand>,
    pub(crate) event_sink: Arc<dyn CallEventSink>,

    listener_ids: Vec<ListenerId>,
    pub(crate) is_bootstrapped: bool,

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
            is_bootstrapped: false,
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
        let quic_ipv6 = self
            .swarm
            .listen_on("/ip6/::/udp/0/quic-v1".parse()?)?;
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

    /// Initiates a connection to the public IPFS node.
    /// If successful, it should trigger RoutingUpdated event for kademlia.
    pub fn dial_dht(&mut self) -> anyhow::Result<()> {
        match PUBLIC_IPFS.parse::<Multiaddr>() {
            Ok(addr) => {
                self.swarm.dial(addr)?;
            }
            Err(e) => return Err(e.into()),
        }
        Ok(())
    }

    /// Initiates the event loop for internal commands and swarm events.
    pub async fn run(mut self) {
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
            SwarmEvent::ConnectionEstablished { peer_id, .. } => {
                self.handle_connection_established(&peer_id)
            }
            SwarmEvent::ConnectionClosed { .. } => {}
            SwarmEvent::IncomingConnection {
                connection_id: _,
                local_addr: _,
                send_back_addr,
            } => self.handle_incoming_connection(send_back_addr),
            SwarmEvent::IncomingConnectionError { .. } => {}
            SwarmEvent::OutgoingConnectionError { .. } => {}
            SwarmEvent::NewListenAddr { .. } => {}
            SwarmEvent::ExpiredListenAddr { .. } => {}
            SwarmEvent::ListenerClosed { .. } => {}
            SwarmEvent::ListenerError { .. } => {}
            SwarmEvent::Dialing { .. } => {}
            SwarmEvent::NewExternalAddrCandidate { .. } => {}
            SwarmEvent::ExternalAddrConfirmed { .. } => {}
            SwarmEvent::ExternalAddrExpired { .. } => {}
            SwarmEvent::NewExternalAddrOfPeer { .. } => {}
            _ => {}
        }
    }
}
