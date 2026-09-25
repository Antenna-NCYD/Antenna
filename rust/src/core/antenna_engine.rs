use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::{AntennaBehaviour, AntennaBehaviourEvent};
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::call_event_sink::CallEventSink;
use futures::StreamExt;
use libp2p::swarm::{dial_opts, SwarmEvent};
use libp2p::{Multiaddr, Swarm};
use libp2p_identity::PeerId;
use std::collections::HashMap;
use std::sync::Arc;
use libp2p::multiaddr::Protocol;
use tokio::sync::mpsc;
use crate::data::discovered_peer::DiscoveredPeer;

#[flutter_rust_bridge::frb(ignore)]
pub struct AntennaEngine {
    pub(crate) swarm: Swarm<AntennaBehaviour>,
    domain_cmd_rx: mpsc::UnboundedReceiver<AntennaDomainCommand>,
    pub(crate) event_sink: Arc<dyn CallEventSink>,

    pub(crate) our_dialable_multiaddrs: Vec<Multiaddr>,
    pub(crate) discovered_peers: HashMap<PeerId, DiscoveredPeer>,
    pub(crate) pending_outbound_requests: HashMap<PeerId, Vec<AntennaSignalingRequest>>,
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
        }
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
                self.event_sink.emit(AntennaDomainEvent::Text(format!(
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
                connection_id: _,
                local_addr: _,
                send_back_addr,
            } => {
                self.event_sink.emit(AntennaDomainEvent::Text(format!(
                    "IncomingConnection: {send_back_addr}"
                )));
            }
            SwarmEvent::IncomingConnectionError { .. } => {}
            SwarmEvent::OutgoingConnectionError { .. } => {}
            SwarmEvent::NewListenAddr { address, .. } => {
                // Indicates our address that we listen locally.
                let mut full_multiaddr = address.clone();
                full_multiaddr.push(Protocol::P2p(self.swarm.local_peer_id().clone()));

                self.our_dialable_multiaddrs.push(full_multiaddr);
            }
            SwarmEvent::ExpiredListenAddr { .. } => {}
            SwarmEvent::ListenerClosed { .. } => {}
            SwarmEvent::ListenerError { .. } => {}
            SwarmEvent::Dialing { .. } => {}
            SwarmEvent::NewExternalAddrCandidate { .. } => {}
            SwarmEvent::ExternalAddrConfirmed { .. } => {}
            SwarmEvent::ExternalAddrExpired { .. } => {}
            SwarmEvent::NewExternalAddrOfPeer { peer_id, address } => {
                // Sent to client, initial (minimal) information to flutter before asking
                // more info to peer
                self.event_sink.emit(AntennaDomainEvent::PeerDiscovered {
                    peer_id: peer_id.to_string(),
                    address: address.to_string(),
                });

                // Ask peer for more information about itself
                if !self.pending_outbound_requests.contains_key(&peer_id) {
                    let req = AntennaSignalingRequest::AskPeerInfo {
                        from_peer_id: self.swarm.local_peer_id().to_string(),
                        from_multiaddrs: self.our_dialable_multiaddrs.iter().map(|a| a.to_string()).collect(),
                    };
                    self.send_swarm_request(req, &peer_id, &address);
                }

                // Inserts discovered peer if missing. Otherwise pushes multiaddr
                self.discovered_peers.entry(peer_id).or_insert(DiscoveredPeer::new()).multiaddrs.insert(address);
            }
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

    pub(crate) fn send_swarm_request(&mut self, req: AntennaSignalingRequest, target_peer_id: &PeerId, target_multiaddr: &Multiaddr) {
        let addr_with_p2p = if target_multiaddr.iter().any(|p| matches!(p, Protocol::P2p(_))) {
            target_multiaddr.clone()
        } else {
            target_multiaddr.clone().with(Protocol::P2p(*target_peer_id))
        };

        self.swarm.add_peer_address(*target_peer_id, addr_with_p2p.clone());
        self.swarm.add_peer_address(*target_peer_id, target_multiaddr.clone());

        if self.swarm.is_connected(&target_peer_id) {
            let _ = self
                .swarm
                .behaviour_mut()
                .signaling
                .send_request(&target_peer_id, req);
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
