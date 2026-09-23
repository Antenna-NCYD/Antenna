use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::AntennaBehaviour;
use crate::core::antenna_engine::AntennaEngine;
use crate::core::tokio_runtime;
use crate::data::antenna_internal_command::AntennaInternalCommand;
use crate::frb_generated::StreamSink;
use libp2p::{identity, noise, tcp, yamux, Multiaddr, Swarm, SwarmBuilder};
use libp2p_identity::PeerId;
use libp2p_webrtc::tokio::Certificate;
use std::sync::Arc;
use std::time::Duration;
use tokio::sync::mpsc;

/// Flutter facing API for initiating its signaling engine.
pub struct AntennaInitiator {
    local_key: identity::Keypair,
    local_peer_id: PeerId,
    cmd_tx: mpsc::UnboundedSender<AntennaInternalCommand>,
    cmd_rx: Option<mpsc::UnboundedReceiver<AntennaInternalCommand>>,
}

impl Default for AntennaInitiator {
    fn default() -> Self {
        Self::new()
    }
}

impl AntennaInitiator {
    pub fn new() -> Self {
        let local_key = identity::Keypair::generate_ed25519();
        let local_peer_id = PeerId::from(local_key.public());
        let (cmd_tx, cmd_rx_raw) = mpsc::unbounded_channel();
        let cmd_rx = Some(cmd_rx_raw);

        Self {
            local_key,
            local_peer_id,
            cmd_tx,
            cmd_rx,
        }
    }

    pub async fn initialize(&mut self, sink: StreamSink<AntennaDomainEvent>) -> anyhow::Result<()> {
        let rt = tokio_runtime::get_runtime();

        // Option<> used to safely pass ownership of the cmd_rx channel to the AntennaEngine
        let cmd_rx = self.cmd_rx.take().ok_or_else(|| {
            anyhow::anyhow!("Initialize can only be called once, cmd_rx is already taken")
        })?;

        let swarm = AntennaInitiator::build_swarm(self.local_key.clone());

        let sink_arc = Arc::new(sink);
        //let sink_clone = Arc::clone(&sink_arc);

        let mut engine = AntennaEngine::new(swarm, cmd_rx, sink_arc);
        engine.listen_default()?;

        // We use a physical thread, so it never gets dropped or pooled by foreign runtimes
        std::thread::spawn(move || {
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
        self.cmd_tx
            .send(AntennaInternalCommand::CallOffer {
                peer_id: _peer_id,
                multiaddr: _multiaddr,
            })
            .map_err(|_| anyhow::anyhow!("Failed to send command"))?;

        Ok(())
    }

    fn build_swarm(keypair: libp2p_identity::Keypair) -> Swarm<AntennaBehaviour> {
        let local_peer_id = PeerId::from(keypair.public());

        let certificate = Certificate::generate(&mut rand::rng()).unwrap();

        SwarmBuilder::with_existing_identity(keypair.clone())
            .with_tokio()
            .with_tcp(
                tcp::Config::default(),
                noise::Config::new,
                yamux::Config::default,
            )
            .unwrap()
            .with_quic()
            .with_other_transport(move |keypair| {
                libp2p_webrtc::tokio::Transport::new(keypair.clone(), certificate)
            })
            .unwrap()
            .with_relay_client(noise::Config::new, yamux::Config::default)
            .unwrap()
            .with_behaviour(|key, relay_client| {
                AntennaBehaviour::new(key, &local_peer_id, relay_client)
            })
            .unwrap()
            .with_swarm_config(|c| c.with_idle_connection_timeout(Duration::from_secs(60)))
            .build()
    }
}
