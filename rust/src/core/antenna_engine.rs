use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::{AntennaBehaviour, AntennaBehaviourEvent};
use crate::core::components::profile::profile_component::ProfileComponent;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::call_event_sink::CallEventSink;
use crate::data::discovered_peer::DiscoveredPeer;
use futures::StreamExt;
use libp2p::swarm::{dial_opts, SwarmEvent};
use libp2p::{Multiaddr, Swarm};
use libp2p_identity::PeerId;
use std::collections::HashMap;
use std::sync::Arc;
use tokio::sync::mpsc;

#[flutter_rust_bridge::frb(ignore)]
pub struct AntennaEngine {
    pub(crate) swarm: Swarm<AntennaBehaviour>,
    domain_cmd_rx: mpsc::UnboundedReceiver<AntennaDomainCommand>,
    pub(crate) event_sink: Arc<dyn CallEventSink>,

    pub(crate) our_dialable_multiaddrs: Vec<Multiaddr>,
    pub(crate) discovered_peers: HashMap<PeerId, DiscoveredPeer>,
    pub(crate) pending_outbound_requests: HashMap<PeerId, Vec<AntennaSignalingRequest>>,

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
            pending_outbound_requests: HashMap::new(),
            event_sink,
            our_dialable_multiaddrs: vec![],
            discovered_peers: HashMap::new(),
            profile: ProfileComponent::default(),
        }
    }

    pub fn get_local_peer_id(&self) -> String {
        self.swarm.local_peer_id().to_string()
    }

    /// Listens on all available network interfaces.
    pub fn listen_default(&mut self) -> anyhow::Result<()> {
        self.swarm
            .listen_on("/ip4/0.0.0.0/udp/0/quic-v1".parse()?)?;
        self.swarm.listen_on("/ip4/0.0.0.0/tcp/0".parse()?)?;
        self.swarm
            .listen_on("/ip4/0.0.0.0/udp/0/webrtc-direct".parse()?)?;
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
            SwarmEvent::NewListenAddr { address, .. } => self.handle_new_listen_addr(address),
            SwarmEvent::ExpiredListenAddr { .. } => {}
            SwarmEvent::ListenerClosed { .. } => {}
            SwarmEvent::ListenerError { .. } => {}
            SwarmEvent::Dialing { .. } => {}
            SwarmEvent::NewExternalAddrCandidate { .. } => {}
            SwarmEvent::ExternalAddrConfirmed { .. } => {}
            SwarmEvent::ExternalAddrExpired { .. } => {}
            SwarmEvent::NewExternalAddrOfPeer { peer_id, address } => {
                self.handle_new_external_addr_of_peer(&peer_id, address)
            }
            _ => {}
        }
    }

    pub fn send_swarm_request(
        &mut self,
        req: AntennaSignalingRequest,
        target_peer_id: &PeerId,
        target_multiaddr: &Multiaddr,
    ) {
        if self.swarm.is_connected(target_peer_id) {
            let _ = self
                .swarm
                .behaviour_mut()
                .signaling
                .send_request(target_peer_id, req);
        } else {
            self.pending_outbound_requests
                .entry(*target_peer_id)
                .or_default()
                .push(req);

            let mut addresses = Vec::<Multiaddr>::new();
            addresses.push(target_multiaddr.clone());
            let dial_opts = dial_opts::DialOpts::peer_id(*target_peer_id)
                .addresses(addresses)
                .build();
            let _ = self.swarm.dial(dial_opts);
        }
    }
}
