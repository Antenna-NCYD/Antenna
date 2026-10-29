use crate::api::antenna_config::AntennaConfig;
use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::api::antenna_identity;
use crate::api::model::peer_info::PeerInfo;
use crate::core::antenna_behavior::AntennaBehaviour;
use crate::core::antenna_engine::{AntennaEngine, CommandReply};
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::frb_generated::StreamSink;
use anyhow::Context;
use libp2p::{identity, noise, tcp, yamux, PeerId, Swarm, SwarmBuilder};
use std::sync::Arc;
use std::time::Duration;
use tokio::sync::{mpsc, oneshot};

pub struct AntennaEngineSetup {
    pub config: AntennaConfig,
    pub peer_id: String,
    pub profile: PeerInfo,
    pub events: StreamSink<AntennaDomainEvent>,
}

pub struct AntennaEngineHandle {
    domain_cmd_tx: mpsc::UnboundedSender<(AntennaDomainCommand, CommandReply)>,
}

impl AntennaEngineHandle {
    pub async fn start(setup: AntennaEngineSetup) -> anyhow::Result<AntennaEngineHandle> {
        let AntennaEngineSetup {
            config,
            peer_id,
            profile,
            events,
        } = setup;

        let local_key =
            tokio::task::spawn_blocking(move || antenna_identity::load_identity(&config, &peer_id))
                .await
                .context("loading identity")??
                .context("identity not found")?;
        let (swarm, peers) = Self::build_swarm(local_key).context("building swarm")?;

        let (domain_cmd_tx, domain_cmd_rx) = mpsc::unbounded_channel();
        let stopped_events = events.clone();
        let mut engine = AntennaEngine::new(swarm, peers, domain_cmd_rx, Arc::new(events));
        engine.profile.update(profile);
        engine.listen_default().context("listening on network")?;

        engine.toggle_local_discovery(false); // TODO : put back to true
        engine.toggle_external_discovery(true); // TODO : Temporary? Should be an option set by user --> default could be disabled

        let engine_task = tokio::spawn(engine.run());
        tokio::spawn(async move {
            let reason = match engine_task.await {
                Ok(()) => "command channel closed".to_string(),
                Err(error) => error.to_string(),
            };
            tracing::error!(%reason, "antenna engine stopped");
            if let Err(error) =
                stopped_events.add_error(anyhow::anyhow!("antenna engine stopped: {reason}"))
            {
                tracing::warn!(%error, "could not report the engine stop, event stream closed");
            }
        });

        Ok(AntennaEngineHandle { domain_cmd_tx })
    }

    pub async fn send_command(&self, command: AntennaDomainCommand) -> anyhow::Result<()> {
        let (reply, response) = oneshot::channel();
        self.domain_cmd_tx
            .send((command, reply))
            .map_err(|_| anyhow::anyhow!("engine stopped"))?;
        response.await.context("engine stopped")?
    }

    #[flutter_rust_bridge::frb(ignore)]
    pub fn build_swarm(
        keypair: identity::Keypair,
    ) -> anyhow::Result<(Swarm<AntennaBehaviour>, AntennaPeers)> {
        let local_peer_id = PeerId::from(keypair.public());
        let peers = AntennaPeers::default();
        let behaviour_peers = peers.clone();

        let swarm = SwarmBuilder::with_existing_identity(keypair.clone())
            .with_tokio()
            .with_tcp(
                tcp::Config::default(),
                noise::Config::new,
                yamux::Config::default,
            )
            .context("configuring TCP transport")?
            .with_quic()
            .with_dns()
            .context("configuring DNS transport")?
            .with_relay_client(noise::Config::new, yamux::Config::default)
            .context("configuring relay client")?
            .with_behaviour(|key, relay_client| {
                AntennaBehaviour::new(key, &local_peer_id, relay_client, behaviour_peers)
                    .map_err(Box::<dyn std::error::Error + Send + Sync>::from)
            })
            .context("creating network behaviour")?
            .with_swarm_config(|c| c.with_idle_connection_timeout(Duration::from_secs(60)))
            .build();

        Ok((swarm, peers))
    }
}
