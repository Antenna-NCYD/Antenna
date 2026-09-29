use crate::shared::mock_event_sink::MockEventSink;
use libp2p::identity;
use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::antenna_initiator::AntennaInitiator;
use rust_lib_antenna::core::antenna_engine::AntennaEngine;
use std::sync::Arc;
use std::time::Duration;
use tokio::sync::mpsc;

pub fn setup_engine() -> (
    AntennaEngine,
    mpsc::UnboundedSender<AntennaDomainCommand>,
    Arc<MockEventSink>,
) {
    let keypair = identity::Keypair::generate_ed25519();
    let (tx, rx) = mpsc::unbounded_channel();
    let sink = Arc::new(MockEventSink::new());
    let swarm = AntennaInitiator::build_swarm(keypair);

    (AntennaEngine::new(swarm, rx, sink.clone()), tx, sink)
}

pub async fn wait_for<F>(sink: &Arc<MockEventSink>, condition: F) -> AntennaDomainEvent
where
    F: Fn(&AntennaDomainEvent) -> bool,
{
    let start = std::time::Instant::now();
    while start.elapsed() < Duration::from_secs(20) {
        {
            let events = sink.events.lock().unwrap();
            if let Some(event) = events.iter().find(|&e| condition(e)) {
                return event.clone();
            }
        }
        tokio::time::sleep(Duration::from_millis(200)).await;
    }
    panic!("Timeout waiting for event");
}
