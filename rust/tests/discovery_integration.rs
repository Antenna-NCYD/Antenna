use libp2p::identity;
use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::antenna_initiator::AntennaInitiator;
use rust_lib_antenna::core::antenna_engine::AntennaEngine;
use rust_lib_antenna::data::call_event_sink::CallEventSink;
use std::sync::{Arc, Mutex};
use std::time::Duration;
use tokio::sync::mpsc;

struct MockEventSink {
    events: Mutex<Vec<AntennaDomainEvent>>,
}

impl MockEventSink {
    fn new() -> Self {
        Self {
            events: Mutex::new(Vec::new()),
        }
    }
}

impl CallEventSink for MockEventSink {
    fn emit(&self, event: AntennaDomainEvent) {
        self.events.lock().unwrap().push(event);
    }
}

fn setup_engine() -> (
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

async fn wait_for<F>(sink: &Arc<MockEventSink>, condition: F) -> AntennaDomainEvent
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

#[tokio::test]
async fn discovery_exchanges_peer_info() {
    let (mut engine_a, _tx_a, sink_a) = setup_engine();
    let (mut engine_b, _tx_b, sink_b) = setup_engine();

    let peer_a_id = engine_a.get_local_peer_id();
    let peer_b_id = engine_b.get_local_peer_id();

    // Start listening on both engines.
    engine_a.listen_default().unwrap();
    engine_b.listen_default().unwrap();

    // Spawn both engines to run plainly.
    tokio::spawn(engine_a.run());
    tokio::spawn(engine_b.run());

    println!("Engines spawned, waiting for discovery...");

    // Handshake sequence on A:
    // 1. PeerDiscovered
    // 2. PeerInfoAcquired

    wait_for(&sink_a, |e| {
        matches!(e, AntennaDomainEvent::PeerDiscovered { .. })
    })
    .await;
    wait_for(&sink_a, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, name } = e {
            peer_id == &peer_b_id && name == "Maurice"
        } else {
            false
        }
    })
    .await;

    // Handshake sequence on B:
    // 1. PeerDiscovered
    // 2. PeerInfoAcquired

    wait_for(&sink_b, |e| {
        matches!(e, AntennaDomainEvent::PeerDiscovered { .. })
    })
    .await;
    wait_for(&sink_b, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, name } = e {
            peer_id == &peer_a_id && name == "Maurice"
        } else {
            false
        }
    })
    .await;

    println!("Full handshake verified on both ends!");
}
