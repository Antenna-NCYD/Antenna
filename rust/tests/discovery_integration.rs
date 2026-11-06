pub mod shared;

use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::model::peer_info::PeerInfo;
use serial_test::serial;
use shared::test_engine;

#[tokio::test]
#[serial]
async fn discovery_exchanges_peer_info() {
    let (mut engine_a, tx_a, sink_a) = test_engine::setup_engine();
    let (mut engine_b, tx_b, sink_b) = test_engine::setup_engine();

    let peer_a_id = engine_a.get_local_peer_id();
    let peer_b_id = engine_b.get_local_peer_id();

    let seconds = 20;

    // Add peer infos to the respective engines.
    tx_a.send(AntennaDomainCommand::SyncProfile {
        info: PeerInfo {
            display_name: "Alice".to_string(),
        },
    })
    .unwrap();
    tx_b.send(AntennaDomainCommand::SyncProfile {
        info: PeerInfo {
            display_name: "Bob".to_string(),
        },
    })
    .unwrap();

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

    let alice_discovers_bob = test_engine::wait_for(&sink_a, seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_b_id
        } else {
            false
        }
    });
    let alice_acquires_bob_info = test_engine::wait_for(&sink_a, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, info } = e {
            peer_id == &peer_b_id && info.display_name == "Bob"
        } else {
            false
        }
    });

    // Handshake sequence on B:
    // 1. PeerDiscovered
    // 2. PeerInfoAcquired

    let bob_discovers_alice = test_engine::wait_for(&sink_b, seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_a_id
        } else {
            false
        }
    });
    let bob_acquires_alice_info = test_engine::wait_for(&sink_b, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, info } = e {
            peer_id == &peer_a_id && info.display_name == "Alice"
        } else {
            false
        }
    });

    tokio::try_join!(
        alice_discovers_bob,
        alice_acquires_bob_info,
        bob_discovers_alice,
        bob_acquires_alice_info
    )
    .unwrap();

    println!("Full handshake verified on both ends!");
}

// Uses the self-hosted kubo DHT server on the local network (see `IPFS` in `antenna_behavior.rs`),
// never public nodes or relays. Requires that server to be reachable from this machine.
#[tokio::test]
#[serial]
async fn kademlia_discovery() {
    if cfg!(not(feature = "dht_integration_tests")) {
        println!("Skipping kademlia_discovery test");
        return;
    }

    let _ = rustls::crypto::aws_lc_rs::default_provider().install_default();
    let (mut engine_alice, _tx_alice, sink_alice) = test_engine::setup_engine();
    let (mut engine_bob, _tx_bob, sink_bob) = test_engine::setup_engine();

    let peer_alice_id = engine_alice.get_local_peer_id();
    let peer_bob_id = engine_bob.get_local_peer_id();

    // Publishing to the public DHT can take a while, so the wait is generous.
    // It waits for 7 minutes.
    let seconds = 420;

    // Add peer infos to the respective engines.
    _tx_alice
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Alice".to_string(),
            },
        })
        .unwrap();
    _tx_bob
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Bob".to_string(),
            },
        })
        .unwrap();

    // Start listening on both engines.
    engine_alice.listen_default().unwrap();
    engine_bob.listen_default().unwrap();

    // Deactivate local discovery.
    engine_alice.toggle_local_discovery(false);
    engine_bob.toggle_local_discovery(false);

    // Activate external discovery.
    engine_alice.toggle_external_discovery(true);
    engine_bob.toggle_external_discovery(true);

    // Dial their respective DHTs
    engine_alice.dial_dht().unwrap();
    engine_bob.dial_dht().unwrap();

    // Spawn engines
    tokio::spawn(engine_alice.run());
    tokio::spawn(engine_bob.run());

    // Let them discover themselves
    let wait2 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let wait1 = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });

    tokio::try_join!(wait1, wait2).unwrap();
}
