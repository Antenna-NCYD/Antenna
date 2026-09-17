use std::collections::HashMap;
use std::sync::Arc;
use std::time::Duration;
use futures::StreamExt;
use libp2p::{dcutr, identify, identity, mdns, multiaddr::Protocol, noise, ping, relay, request_response::{self, json, ProtocolSupport}, swarm::{NetworkBehaviour, SwarmEvent}, tcp, yamux, Multiaddr, PeerId, StreamProtocol, Swarm, SwarmBuilder};
use libp2p::swarm::dial_opts;
use serde::{Deserialize, Serialize};
use tokio::sync::mpsc;
use crate::api::run_time;
use crate::frb_generated::StreamSink;


pub const ANTENNA_SIGNALING_PROTOCOL: &str = "/antenna/signaling/1.0.0";

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
enum SignalingRequest {
    CallInvite {
        peer_id: String,
    },
    CallBye {
        peer_id: String
    }
}

#[flutter_rust_bridge::frb(ignore)]
#[derive(Serialize, Deserialize, Debug)]
enum SignalingResponse {
    CallRingTrying {
        peer_id: String
    }
}

#[flutter_rust_bridge::frb(ignore)]
#[derive(NetworkBehaviour)]
struct VoiceSignalingBehaviour {
    pub ping: ping::Behaviour,
    pub identify: identify::Behaviour,
    pub relay: relay::client::Behaviour,
    pub dcutr: dcutr::Behaviour,
    pub mdns: mdns::tokio::Behaviour,
    pub request_response: json::Behaviour<SignalingRequest, SignalingResponse>,
}

impl VoiceSignalingBehaviour {
    fn new(key_pair: &libp2p::identity::Keypair, local_peer_id: &PeerId, relay_client: relay::client::Behaviour) -> Self {
        let identify_config = identify::Config::new("/antenna/1.0.0".to_string(), key_pair.public());
        let mdns = mdns::tokio::Behaviour::new(mdns::Config::default(), *local_peer_id).unwrap();

        VoiceSignalingBehaviour {
            ping: ping::Behaviour::default(),
            identify: identify::Behaviour::new(identify_config),
            relay: relay_client,
            dcutr: dcutr::Behaviour::new(*local_peer_id),
            mdns,
            request_response: json::Behaviour::<SignalingRequest, SignalingResponse>::new(
                [(StreamProtocol::new(ANTENNA_SIGNALING_PROTOCOL), ProtocolSupport::Full)],
                request_response::Config::default()
            ),
        }
    }
}

enum AntennaSignalCommand {
    Dial {
        peer_id: PeerId,
        multiaddr: Multiaddr,
    }
}


#[flutter_rust_bridge::frb(ignore)]
pub struct SignalingEngine {
    swarm: Swarm<VoiceSignalingBehaviour>,
    cmd_rx: mpsc::UnboundedReceiver<AntennaSignalCommand>,
    local_peer_id: PeerId,
    pending_outbound_requests: HashMap<PeerId, Vec<SignalingRequest>>,

    // On utilise CallEventSink pour polymorphiser les types différentes de de StreamSink
    event_sink: Arc<dyn CallEventSink>
}

impl SignalingEngine {
    pub fn new(swarm: Swarm<VoiceSignalingBehaviour>, cmd_rx: mpsc::UnboundedReceiver<AntennaSignalCommand>, event_sink: Arc<dyn CallEventSink>) -> Self {
        let local_peer_id = *swarm.local_peer_id();
        SignalingEngine {
            swarm,
            cmd_rx,
            local_peer_id,
            pending_outbound_requests: HashMap::new(),
            event_sink
        }
    }

    pub fn listen_default(&mut self) -> anyhow::Result<()> {
        self.swarm.listen_on("/ip4/0.0.0.0/udp/0/quic-v1".parse()?)?;
        self.swarm.listen_on("/ip4/0.0.0.0/tcp/0".parse()?)?;
        Ok(())
    }

    pub async fn run(&mut self) {
        let _ = self.event_sink.event(format!("je suis: {}", self.swarm.local_peer_id()));
        loop {
            tokio::select! {
                Some(cmd) = self.cmd_rx.recv() => {
                    match cmd {
                        AntennaSignalCommand::Dial {peer_id, multiaddr} => {
                            let addr_with_p2p = if multiaddr.iter().any(|p| matches!(p, Protocol::P2p(_))) {
                                multiaddr.clone()
                            } else {
                                multiaddr.clone().with(Protocol::P2p(peer_id))
                            };

                            self.swarm.add_peer_address(peer_id, addr_with_p2p.clone());
                            self.swarm.add_peer_address(peer_id, multiaddr.clone());

                            let _ = self.event_sink.event(format!("Dial vers peer: {}", peer_id));

                            // On invite une appel; on appel notre destinataire
                            let req = SignalingRequest::CallInvite {
                                peer_id: self.local_peer_id.to_string(),
                            };

                            if self.swarm.is_connected(&peer_id) {
                                let _ = self.swarm.behaviour_mut().request_response.send_request(&peer_id, req);
                            }
                            else {
                                self.pending_outbound_requests.entry(peer_id).or_default().push(req);

                                let mut addresses = Vec::<Multiaddr>::new();
                                addresses.push(multiaddr);
                                let dial_opts = dial_opts::DialOpts::peer_id(peer_id).addresses(addresses).build();
                                let _ = self.swarm.dial(dial_opts);
                            }
                        }
                    }
                },
                swarm_event = self.swarm.select_next_some() => {
                    match swarm_event {
                        SwarmEvent::Behaviour(VoiceSignalingBehaviourEvent::Mdns(mdns::Event::Discovered(list))) => {
                            //let mut peer_id: String = String::new();
                            for (_peer_id, multiaddr) in list {
                                let _ = self.event_sink.event(format!("mDNS découvre: {multiaddr}"));
                                // if peer_id.is_empty() {
                                //     peer_id = _peer_id.to_string();
                                // }
                                self.swarm.add_peer_address(_peer_id, multiaddr.clone());
                            }
                            //let _ = self.event_sink.event(format!("mDNS découvre: {peer_id}"));
                        },
                        SwarmEvent::ConnectionEstablished { peer_id, .. } => {
                            let _ = self.event_sink.event(format!("ConnectionEstablished: {peer_id}"));
                            let requests = self.pending_outbound_requests.remove(&peer_id);
                            if requests.is_some() {
                                for req in requests.unwrap() {
                                    let _ = self.swarm.behaviour_mut().request_response.send_request(&peer_id, req);
                                }
                            }
                        },
                        SwarmEvent::IncomingConnection {connection_id, local_addr, send_back_addr} => {
                            let _ = self.event_sink.event(format!("IncomingConnection: {send_back_addr}"));

                            // let dial_opts = dial_opts::DialOpts::unknown_peer_id().address(send_back_addr).build();
                            // self.swarm.dial(dial_opts).unwrap();
                        },
                        SwarmEvent::Behaviour(VoiceSignalingBehaviourEvent::RequestResponse(req_res_event)) => {
                            match req_res_event {
                                request_response::Event::Message { peer, message, .. } => match message {
                                    request_response::Message::Request {request_id: _, request, channel} => match request {
                                        SignalingRequest::CallInvite {peer_id} => {
                                            let _ = self.event_sink.event(format!("CallInvite de: {peer_id}"));

                                            let res = SignalingResponse::CallRingTrying {peer_id};

                                            let _ = self.swarm.behaviour_mut().request_response.send_response(channel, res);
                                            let _ = self.event_sink.event("CallInvite: -- Envoyé une réponse".to_string());
                                        },
                                        _ => {}
                                    },
                                    request_response::Message::Response {request_id, response} => {
                                        match response {
                                            SignalingResponse::CallRingTrying {peer_id} => {
                                                let _ = self.event_sink.event(format!("CallRingTrying de: {peer_id}"));
                                            }
                                        }
                                    },
                                    _ => {}
                                },
                                _ => {}
                            }
                        },
                        _ => {}
                    }
                }
            }
        }
    }
}

pub trait CallEventSink: Send + Sync + 'static {
    fn event(&self, event: String);
}

impl CallEventSink for StreamSink<String> {
    fn event(&self, event: String) {
        let _ = self.add(event);
    }
}

pub struct Signaling {
    //engine: *mut SignalingEngine,
    local_key: identity::Keypair,
    local_peer_id: PeerId,
    cmd_tx: mpsc::UnboundedSender<AntennaSignalCommand>,
    cmd_rx: Option<mpsc::UnboundedReceiver<AntennaSignalCommand>>
}

impl Signaling {
    pub fn new() -> Self {
        let local_key = identity::Keypair::generate_ed25519();
        let local_peer_id = PeerId::from(local_key.public());
        let (cmd_tx, cmd_rx_raw) = mpsc::unbounded_channel();
        let cmd_rx = Some(cmd_rx_raw);

        Self {
            //engine: null_mut(),
            local_key,
            local_peer_id,
            cmd_tx,
            cmd_rx
        }
    }

    #[inline(never)]
    #[no_mangle]
    pub async fn initialize(&mut self, sink: StreamSink<String>) -> anyhow::Result<()> {
        let rt = run_time::get_runtime();

        let cmd_rx = self.cmd_rx.take().ok_or_else(|| {
            anyhow::anyhow!("Initialize can only be called once, cmd_rx is already taken")
        })?;

        let swarm = SwarmBuilder::with_existing_identity(self.local_key.clone())
            .with_tokio()
            .with_tcp(
                tcp::Config::default(),
                noise::Config::new,
                yamux::Config::default,
            ).unwrap()
            .with_quic()
            .with_relay_client(noise::Config::new, yamux::Config::default).unwrap()
            .with_behaviour(|key, relay_client| {
                VoiceSignalingBehaviour::new(key, &self.local_peer_id, relay_client)
            }).unwrap()
            .with_swarm_config(|c| c.with_idle_connection_timeout(Duration::from_secs(60)))
            .build();

        let sink_arc = Arc::new(sink);
        let sink_clone = Arc::clone(&sink_arc);

        let mut engine = SignalingEngine::new(swarm, cmd_rx, sink_arc);
        engine.listen_default()?;

        //We use a physical thread so it never gets dropped or pooled by foreign runtimes
        std::thread::spawn(move || {
            let _ = sink_clone.add("bonjour 2".to_string());

            // Bind the concurrent select loop explicitly to the runtime engine
            rt.block_on(async move {
                engine.run().await;
            });
        });

        Ok(())
    }

    pub async fn dial(&self, addr: String, peer_id: String) -> anyhow::Result<()> {
        let _multiaddr = addr.parse::<Multiaddr>()?;
        let _peer_id = peer_id.parse::<PeerId>()?;
        self.cmd_tx.send(AntennaSignalCommand::Dial{peer_id: _peer_id, multiaddr: _multiaddr}).map_err(|_| anyhow::anyhow!("Failed to send command"))?;

        Ok(())
    }
}