use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::{AntennaBehaviour, AntennaBehaviourEvent};
use crate::data::antenna_internal_command::AntennaInternalCommand;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::call_event_sink::CallEventSink;
use futures::StreamExt;
use libp2p::swarm::SwarmEvent;
use libp2p::Swarm;
use libp2p_identity::PeerId;
use std::collections::HashMap;
use std::sync::Arc;
use tokio::sync::mpsc;

#[flutter_rust_bridge::frb(ignore)]
pub struct AntennaEngine {
    // TODO à voir si on utilise toujours pub(crate)
    pub(crate) swarm: Swarm<AntennaBehaviour>,
    cmd_rx: mpsc::UnboundedReceiver<AntennaInternalCommand>,
    pub(crate) event_sink: Arc<dyn CallEventSink>,
    pub(crate) pending_outbound_requests: HashMap<PeerId, Vec<AntennaSignalingRequest>>,
}

impl AntennaEngine {
    pub fn new(
        swarm: Swarm<AntennaBehaviour>,
        cmd_rx: mpsc::UnboundedReceiver<AntennaInternalCommand>,
        event_sink: Arc<dyn CallEventSink>,
    ) -> Self {
        Self {
            swarm,
            cmd_rx,
            pending_outbound_requests: HashMap::new(),
            event_sink,
        }
    }

    /// Listens on all available network interfaces.
    pub fn listen_default(&mut self) -> anyhow::Result<()> {
        self.swarm.listen_on("/ip4/0.0.0.0/udp/0/quic-v1".parse()?)?;
        self.swarm.listen_on("/ip4/0.0.0.0/tcp/0".parse()?)?;
        self.swarm.listen_on("/ip4/0.0.0.0/udp/0/webrtc-direct".parse()?)?;
        Ok(())

    }

    /// Initiates the event loop for internal commands and swarm events.
    pub async fn run(mut self) {
        let _ = self
            .event_sink
            .handle_event(AntennaDomainEvent::Text(format!(
                "je suis: {}",
                self.swarm.local_peer_id()
            )));
        loop {
            tokio::select! {
                Some(cmd) = self.cmd_rx.recv() => self.handle_command_event(cmd),
                swarm_event = self.swarm.select_next_some() => self.handle_swarm_event(swarm_event),
            }
        }
    }

    fn handle_swarm_event(&mut self, swarm_event: SwarmEvent<AntennaBehaviourEvent>) {
        match swarm_event {
            SwarmEvent::Behaviour(b_event) => self.handle_behavior_event(b_event),
            SwarmEvent::ConnectionEstablished { peer_id, .. } => {
                let _ = self
                    .event_sink
                    .handle_event(AntennaDomainEvent::Text(format!(
                        "ConnectionEstablished: {peer_id}"
                    )));
                let requests = self.pending_outbound_requests.remove(&peer_id);
                if requests.is_some() {
                    for req in requests.unwrap() {
                        let _ = self
                            .swarm
                            .behaviour_mut()
                            .signaling
                            .send_request(&peer_id, req);
                    }
                }
            }
            SwarmEvent::ConnectionClosed { .. } => {}
            SwarmEvent::IncomingConnection {
                connection_id,
                local_addr,
                send_back_addr,
            } => {
                let _ = self
                    .event_sink
                    .handle_event(AntennaDomainEvent::Text(format!(
                        "IncomingConnection: {send_back_addr}"
                    )));
            }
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

    fn handle_behavior_event(&mut self, event: AntennaBehaviourEvent) {
        match event {
            AntennaBehaviourEvent::Mdns(e) => self.handle_mdns(e),
            AntennaBehaviourEvent::Identify(e) => self.handle_identify(e),
            AntennaBehaviourEvent::Signaling(e) => self.handle_signaling(e),
            _ => {}
        }
    }
}
