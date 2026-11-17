#![allow(dead_code)]

use crate::shared::mock_event_sink::MockEventSink;
use libp2p::identity;
use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::antenna_engine::AntennaEngineHandle;
use rust_lib_antenna::api::model::peer_connection_status::PeerConnectionStatus;
use rust_lib_antenna::core::antenna_engine::{AntennaEngine, CommandReply};
use std::sync::Arc;
use std::time::Duration;
use tokio::sync::{mpsc, oneshot};
use tokio::task::JoinHandle;

#[allow(unused)]
#[derive(Debug, Clone, Copy)]
pub enum PeerCheckMode {
    AtLeastOnePeer,
    AllPeers,
}

pub struct TestCommands(mpsc::UnboundedSender<(AntennaDomainCommand, CommandReply)>);
impl TestCommands {
    pub fn send(
        &self,
        command: AntennaDomainCommand,
    ) -> Result<(), mpsc::error::SendError<(AntennaDomainCommand, CommandReply)>> {
        let (reply, _) = oneshot::channel();
        self.0.send((command, reply))
    }
}

pub fn setup_engine() -> (AntennaEngine, TestCommands, Arc<MockEventSink>) {
    setup_engine_with_keypair(identity::Keypair::generate_ed25519())
}

pub fn setup_engine_with_keypair(
    keypair: identity::Keypair,
) -> (AntennaEngine, TestCommands, Arc<MockEventSink>) {
    let (tx, rx) = mpsc::unbounded_channel();
    let sink = Arc::new(MockEventSink::new());
    let (swarm, peers) =
        AntennaEngineHandle::build_swarm(keypair).expect("test swarm should build");

    let mut engine = AntennaEngine::new(swarm, peers, rx, sink.clone());
    // In the majority of cases, we want to enable local discovery and external discovery disabled.
    engine.toggle_local_discovery(true);
    engine.toggle_external_discovery(false);

    (engine, TestCommands(tx), sink)
}

pub async fn wait_for<F>(
    sink: &Arc<MockEventSink>,
    seconds: u64,
    condition: F,
) -> Result<AntennaDomainEvent, String>
where
    F: Fn(&AntennaDomainEvent) -> bool,
{
    let start = std::time::Instant::now();
    while start.elapsed() < Duration::from_secs(seconds) {
        {
            let events = sink.events.lock().unwrap();
            if let Some(event) = events.iter().find(|&e| condition(e)) {
                return Ok(event.clone());
            }
        }
        tokio::time::sleep(Duration::from_millis(200)).await;
    }
    Err("Timeout waiting for event".to_string())
}

/// Waits until `sink` has received, for every peer in `peers`, an event for which `condition(event, peer)` is true.
async fn wait_for_each<P, F>(
    sink: &Arc<MockEventSink>,
    seconds: u64,
    peers: &[P],
    condition: F,
) -> Result<(), String>
where
    P: std::fmt::Debug,
    F: Fn(&AntennaDomainEvent, &P) -> bool,
{
    let start = std::time::Instant::now();
    let mut missing: Vec<&P> = peers.iter().collect();
    while start.elapsed() < Duration::from_secs(seconds) {
        {
            let events = sink.events.lock().unwrap();
            missing.retain(|peer| !events.iter().any(|e| condition(e, peer)));
        }
        if missing.is_empty() {
            // The condition is true for all peers
            return Ok(());
        }
        tokio::time::sleep(Duration::from_millis(50)).await;
    }
    Err(format!(
        "Timeout waiting for event from peers: {:?}",
        missing
    ))
}

async fn wait_for_at_least<P, F>(
    sink: &Arc<MockEventSink>,
    seconds: u64,
    peers: &[P],
    condition: F,
) -> Result<(), String>
where
    P: std::fmt::Debug,
    F: Fn(&AntennaDomainEvent, &P) -> bool,
{
    let start = std::time::Instant::now();
    while start.elapsed() < Duration::from_secs(seconds) {
        {
            let events = sink.events.lock().unwrap();
            // The event is true for at least one peer
            if events
                .iter()
                .any(|event| peers.iter().any(|peer| condition(event, peer)))
            {
                return Ok(());
            }
        }
        tokio::time::sleep(Duration::from_millis(50)).await;
    }
    Err(format!(
        "Timeout waiting for event from one of the peers: {:?}",
        peers
    ))
}

/// Creates a vector of join handles for checking events for each peer against all other peers.
///
/// let n be the number of peers, it's the equivalent of `test_engine::wait_for` call for each peer
/// for all other peers: n^2 calls of `test_engine::wait_for` function.
pub fn make_checks_for_each_peers<P, F>(
    sinks: &[Arc<MockEventSink>],
    peers: &[P],
    seconds: u64,
    condition: F,
    peer_check_mode: PeerCheckMode,
) -> Vec<JoinHandle<Result<(), String>>>
where
    // P and F are both shared and can be sent between threads, which is why we use Send + Sync.
    P: Clone + std::fmt::Debug + Send + Sync + 'static,
    F: Fn(&AntennaDomainEvent, &P) -> bool + Send + Sync + 'static,
{
    let condition = Arc::new(condition);
    sinks
        .iter()
        .enumerate()
        .map(|(i, sink)| {
            setup_checks_for_all_other_peers(peers, seconds, &condition, i, sink, peer_check_mode)
        })
        .collect()
}

fn setup_checks_for_all_other_peers<P, F>(
    peers: &[P],
    seconds: u64,
    condition: &Arc<F>,
    i: usize,
    sink: &Arc<MockEventSink>,
    peer_check_mode: PeerCheckMode,
) -> JoinHandle<Result<(), String>>
where
    P: Clone + std::fmt::Debug + Send + Sync + 'static,
    F: Fn(&AntennaDomainEvent, &P) -> bool + Send + Sync + 'static,
{
    let sink = Arc::clone(sink);
    let condition = Arc::clone(condition);
    let expected: Vec<P> = peers
        .iter()
        .enumerate()
        .filter(|(j, _)| *j != i)
        .map(|(_, peer)| peer.clone())
        .collect();
    tokio::spawn(async move {
        match peer_check_mode {
            PeerCheckMode::AllPeers => {
                wait_for_each(&sink, seconds, &expected, |e, peer| condition(e, peer)).await
            }
            PeerCheckMode::AtLeastOnePeer => {
                wait_for_at_least(&sink, seconds, &expected, |e, peer| condition(e, peer)).await
            }
        }
    })
}

/// Creates one check per sink
pub fn make_checks_for_sinks_for_all_other_peers<P, F>(
    sinks: &[Arc<MockEventSink>],
    peers: &[P],
    seconds: u64,
    condition: F,
    peer_check_mode: PeerCheckMode,
) -> Vec<JoinHandle<Result<(), String>>>
where
    P: Clone + std::fmt::Debug + Send + Sync + 'static,
    F: Fn(&AntennaDomainEvent, &P) -> bool + Send + Sync + 'static,
{
    let condition = Arc::new(condition);
    sinks
        .iter()
        .map(|sink| {
            let sink = Arc::clone(sink);
            let condition = Arc::clone(&condition);
            let peers = peers.to_vec();
            tokio::spawn(async move {
                match peer_check_mode {
                    PeerCheckMode::AllPeers => {
                        wait_for_each(&sink, seconds, &peers, |e, peer| condition(e, peer)).await
                    }
                    PeerCheckMode::AtLeastOnePeer => {
                        wait_for_at_least(&sink, seconds, &peers, |e, peer| condition(e, peer))
                            .await
                    }
                }
            })
        })
        .collect()
}

pub async fn wait_for_reconnection(
    sink: &Arc<MockEventSink>,
    seconds: u64,
    peer: &str,
) -> Result<(), String> {
    let start = std::time::Instant::now();
    while start.elapsed() < Duration::from_secs(seconds) {
        {
            let events = sink.events.lock().unwrap();
            let statuses = events.iter().filter_map(|event| match event {
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status }
                    if peer_id == peer =>
                {
                    Some(*status)
                }
                _ => None,
            });
            let mut was_disconnected = false;
            for status in statuses {
                match status {
                    PeerConnectionStatus::Disconnected => was_disconnected = true,
                    PeerConnectionStatus::Direct if was_disconnected => return Ok(()),
                    _ => {}
                }
            }
        }
        tokio::time::sleep(Duration::from_millis(200)).await;
    }
    Err(format!("Timeout waiting for reconnection of peer {peer}"))
}
