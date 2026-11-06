use crate::shared::mock_event_sink::MockEventSink;
use libp2p::identity;
use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::antenna_engine::AntennaEngineHandle;
use rust_lib_antenna::core::antenna_engine::{AntennaEngine, CommandReply};
use std::sync::Arc;
use std::time::Duration;
use tokio::sync::{mpsc, oneshot};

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
    let keypair = identity::Keypair::generate_ed25519();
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
