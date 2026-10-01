pub mod shared;

use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use shared::test_engine;

#[tokio::test]
async fn discovery_exchanges_peer_info() {
    let (mut engine_a, _tx_a, sink_a) = test_engine::setup_engine();
    let (mut engine_b, _tx_b, sink_b) = test_engine::setup_engine();

    let peer_a_id = engine_a.get_local_peer_id();
    let peer_b_id = engine_b.get_local_peer_id();

    let seconds = 20;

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

    test_engine::wait_for(&sink_a, seconds, |e| {
        matches!(e, AntennaDomainEvent::PeerDiscovered { .. })
    })
    .await
    .unwrap();
    test_engine::wait_for(&sink_a, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, name } = e {
            peer_id == &peer_b_id && name == "Maurice"
        } else {
            false
        }
    })
    .await
    .unwrap();

    // Handshake sequence on B:
    // 1. PeerDiscovered
    // 2. PeerInfoAcquired

    test_engine::wait_for(&sink_b, seconds, |e| {
        matches!(e, AntennaDomainEvent::PeerDiscovered { .. })
    })
    .await
    .unwrap();
    test_engine::wait_for(&sink_b, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, name } = e {
            peer_id == &peer_a_id && name == "Maurice"
        } else {
            false
        }
    })
    .await
    .unwrap();

    println!("Full handshake verified on both ends!");
}
