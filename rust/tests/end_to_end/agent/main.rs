//! `antenna_test_agent`: runs on a test machine. It hosts an Antenna engine and exposes it to the
//! orchestrator through a TCP control port (see `protocol.rs`).
//!
//! Usage: `antenna_test_agent [--port <PORT>]`

#[path = "../protocol.rs"]
mod protocol;

use anyhow::{bail, Context, Error};
use libp2p::identity;
use protocol::{
    receive_line, send_line, OrchestratorMessage, TestAgentMessage, DEFAULT_AGENT_PORT,
};
use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::antenna_engine::AntennaEngineHandle;
use rust_lib_antenna::api::model::peer_profile::PeerProfile;
use rust_lib_antenna::core::antenna_engine::{AntennaEngine, CommandReply};
use rust_lib_antenna::data::call_event_sink::CallEventSink;
use std::sync::Arc;
use tokio::io::BufReader;
use tokio::net::tcp::{OwnedReadHalf, OwnedWriteHalf};
use tokio::net::TcpListener;
use tokio::sync::mpsc::{UnboundedReceiver, UnboundedSender};
use tokio::sync::{mpsc, oneshot};

/// Forwards every engine event to the orchestrator.
struct ForwardingSink(mpsc::UnboundedSender<TestAgentMessage>);

impl CallEventSink for ForwardingSink {
    fn emit(&self, event: AntennaDomainEvent) {
        let _ = self.0.send(TestAgentMessage::Event(event));
    }
}

fn parse_port() -> anyhow::Result<u16> {
    let args: Vec<String> = std::env::args().collect();
    match args.iter().position(|arg| arg == "--port") {
        Some(index) => args
            .get(index + 1)
            .context("--port needs a value")?
            .parse()
            .context("invalid port"),
        None => Ok(DEFAULT_AGENT_PORT),
    }
}

/// Engine logs go to stderr, so they end up in `agent.log`, which the orchestrator prints at the
/// end of the run. Filter with `RUST_LOG` (default: the engine at debug, libp2p discovery at info).
fn init_logging() {
    let filter = tracing_subscriber::EnvFilter::try_from_default_env().unwrap_or_else(|_| {
        tracing_subscriber::EnvFilter::new(
            "warn,rust_lib_antenna=debug,libp2p_kad=info,libp2p_identify=info,libp2p_swarm=info",
        )
    });
    let _ = tracing_subscriber::fmt()
        .with_env_filter(filter)
        .with_writer(std::io::stderr)
        .with_ansi(false)
        .try_init();
}

#[tokio::main]
async fn main() -> anyhow::Result<()> {
    let port: u16 = parse_port()?;
    let _ = rustls::crypto::aws_lc_rs::default_provider().install_default();
    init_logging();

    let listener: TcpListener = TcpListener::bind(("0.0.0.0", port))
        .await
        .with_context(|| format!("binding control port {port}"))?;

    println!("[agent] waiting for the orchestrator on port {port}");
    let (stream, orchestrator) = listener.accept().await?;

    println!("[agent] orchestrator connected from {orchestrator}");

    // Disable Nagle's algorithm to reduce latency
    stream.set_nodelay(true)?;

    let (read_half, mut write_half) = stream.into_split();

    let mut reader = BufReader::new(read_half);

    // A single task owns the writer, so messages never interleave.
    let (out_tx, mut out_rx) = mpsc::unbounded_channel::<TestAgentMessage>();
    tokio::spawn(async move {
        write_to_orchestrator(&mut write_half, out_rx).await;
    });

    let (display_name, local_discovery, external_discovery) =
        wait_for_orchestrator(&mut reader).await?;

    let (cmd_tx, mut engine, peer_id) = setup_engine(&out_tx)?;

    // Update peer profile
    let (reply, _) = oneshot::channel();
    cmd_tx
        .send((
            AntennaDomainCommand::SyncProfile {
                profile: PeerProfile { display_name },
            },
            reply,
        ))
        .map_err(|_| anyhow::anyhow!("engine channel closed"))?;

    engine.listen_default()?;
    engine.toggle_local_discovery(local_discovery);
    engine.toggle_external_discovery(external_discovery);
    if external_discovery {
        if let Err(error) = engine.dial_dht() {
            eprintln!("[agent] DHT dial failed: {error:#}");
        }
    }

    // Start antenna engine
    tokio::spawn(engine.run());
    println!("[agent] engine started, peer id {peer_id}");

    // Tell the orchestrator that we're ready
    out_tx.send(TestAgentMessage::Ready { peer_id })?;

    loop {
        match receive_line::<OrchestratorMessage>(&mut reader).await {
            Ok(Some(OrchestratorMessage::Command { id, command })) => {
                println!("[agent] command #{id}: {command:?}");
                let (reply, result) = oneshot::channel();
                if cmd_tx.send((command, reply)).is_err() {
                    bail!("the engine stopped");
                }
                let out = out_tx.clone();
                tokio::spawn(async move {
                    let result = match result.await {
                        Ok(Ok(())) => Ok(()),
                        Ok(Err(error)) => Err(format!("{error:#}")),
                        Err(_) => Err("the engine dropped the command".to_string()),
                    };
                    let _ = out.send(TestAgentMessage::CommandResult { id, result });
                });
            }
            Ok(Some(OrchestratorMessage::Setup { .. })) => {
                eprintln!("[agent] ignoring a second Setup");
            }
            Ok(Some(OrchestratorMessage::Terminate)) | Ok(None) => break,
            Err(error) => {
                eprintln!("[agent] invalid message: {error:#}");
                break;
            }
        }
    }

    println!("[agent] shutting down");
    std::process::exit(0);
}

fn setup_engine(
    out_tx: &UnboundedSender<TestAgentMessage>,
) -> Result<
    (
        UnboundedSender<(AntennaDomainCommand, CommandReply)>,
        AntennaEngine,
        String,
    ),
    Error,
> {
    let (swarm, peers) = AntennaEngineHandle::build_swarm(identity::Keypair::generate_ed25519())?;
    let (cmd_tx, cmd_rx) = mpsc::unbounded_channel();
    let mut engine = AntennaEngine::new(
        swarm,
        peers,
        cmd_rx,
        Arc::new(ForwardingSink(out_tx.clone())),
    );
    let peer_id = engine.get_local_peer_id();
    Ok((cmd_tx, engine, peer_id))
}

async fn wait_for_orchestrator(
    mut reader: &mut BufReader<OwnedReadHalf>,
) -> Result<(String, bool, bool), Error> {
    let Some(OrchestratorMessage::Setup {
        display_name,
        local_discovery,
        external_discovery,
    }) = receive_line::<OrchestratorMessage>(&mut reader).await?
    else {
        bail!("the first message must be Setup");
    };
    Ok((display_name, local_discovery, external_discovery))
}

async fn write_to_orchestrator(
    mut write_half: &mut OwnedWriteHalf,
    mut out_rx: UnboundedReceiver<TestAgentMessage>,
) {
    while let Some(message) = out_rx.recv().await {
        if let Err(error) = send_line(&mut write_half, &message).await {
            eprintln!("[agent] could not write to the orchestrator: {error:#}");
            std::process::exit(1);
        }
    }
}
