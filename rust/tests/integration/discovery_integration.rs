#[path = "../shared/mod.rs"]
mod shared;

use crate::shared::test_engine::PeerCheckMode;
use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::model::peer_connection_status::PeerConnectionStatus;
use rust_lib_antenna::api::model::peer_profile::PeerProfile;
use serial_test::serial;
use shared::test_engine;

#[tokio::test]
async fn discovery_exchanges_profile() {
    let (mut engine_a, tx_a, sink_a) = test_engine::setup_engine();
    let (mut engine_b, tx_b, sink_b) = test_engine::setup_engine();

    let peer_a_id = engine_a.get_local_peer_id();
    let peer_b_id = engine_b.get_local_peer_id();

    let seconds = 20;

    // Add profiles to the respective engines.
    tx_a.send(AntennaDomainCommand::SyncProfile {
        profile: PeerProfile {
            display_name: "Alice".to_string(),
        },
    })
    .unwrap();
    tx_b.send(AntennaDomainCommand::SyncProfile {
        profile: PeerProfile {
            display_name: "Bob".to_string(),
        },
    })
    .unwrap();

    println!("Engines spawned, waiting for discovery...");

    // Handshake sequence on A:
    // 1. PeerDiscovered
    // 2. ProfileAcquired

    let alice_discovers_bob = test_engine::wait_for(&sink_a, seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_b_id
        } else {
            false
        }
    });
    let alice_acquires_bob_profile = test_engine::wait_for(&sink_a, seconds, |e| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, profile } = e {
            peer_id == &peer_b_id && profile.display_name == "Bob"
        } else {
            false
        }
    });

    // Handshake sequence on B:
    // 1. PeerDiscovered
    // 2. ProfileAcquired

    let bob_discovers_alice = test_engine::wait_for(&sink_b, seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_a_id
        } else {
            false
        }
    });
    let bob_acquires_alice_profile = test_engine::wait_for(&sink_b, seconds, |e| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, profile } = e {
            peer_id == &peer_a_id && profile.display_name == "Alice"
        } else {
            false
        }
    });

    // Start listening on both engines.
    engine_a.listen_default().unwrap();
    engine_b.listen_default().unwrap();

    // Spawn both engines to run plainly.
    tokio::spawn(engine_a.run());
    tokio::spawn(engine_b.run());

    tokio::try_join!(
        alice_discovers_bob,
        alice_acquires_bob_profile,
        bob_discovers_alice,
        bob_acquires_alice_profile
    )
    .unwrap();

    println!("Full handshake verified on both ends!");
}

#[tokio::test]
async fn disable_enable_local_discovery() {
    let (mut engine_a, tx_a, sink_a) = test_engine::setup_engine();
    let (mut engine_b, tx_b, sink_b) = test_engine::setup_engine();

    let peer_a_id = engine_a.get_local_peer_id();
    let peer_b_id = engine_b.get_local_peer_id();

    let seconds = 20;
    let negative_test_seconds = 10;

    // Add profiles to the respective engines.
    tx_a.send(AntennaDomainCommand::SyncProfile {
        profile: PeerProfile {
            display_name: "Alice".to_string(),
        },
    })
    .unwrap();
    tx_b.send(AntennaDomainCommand::SyncProfile {
        profile: PeerProfile {
            display_name: "Bob".to_string(),
        },
    })
    .unwrap();

    // Let discover themselves (should not work)
    let alice_discovers_bob = test_engine::wait_for(&sink_a, negative_test_seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_b_id
        } else {
            false
        }
    });
    let bob_discovers_alice = test_engine::wait_for(&sink_b, negative_test_seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_a_id
        } else {
            false
        }
    });

    // Start listening on both engines.
    engine_a.listen_default().unwrap();
    engine_b.listen_default().unwrap();

    // Alice's engine has mdns enabled, Bob's engine has mdns disabled
    engine_a.toggle_local_discovery(true);
    engine_b.toggle_local_discovery(false);

    // Spawn both engines to run plainly.
    tokio::spawn(engine_a.run());
    tokio::spawn(engine_b.run());

    assert!(tokio::try_join!(alice_discovers_bob, bob_discovers_alice,).is_err());

    // Enable Bob's mdns
    tx_b.send(AntennaDomainCommand::ToggleLocalDiscovery { toggle: true })
        .unwrap();

    // Let discover themselves (should work)
    let alice_discovers_bob = test_engine::wait_for(&sink_a, seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_b_id
        } else {
            false
        }
    });
    let bob_discovers_alice = test_engine::wait_for(&sink_b, seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_a_id
        } else {
            false
        }
    });

    tokio::try_join!(alice_discovers_bob, bob_discovers_alice,).unwrap();
}

#[tokio::test]
async fn disable_enable_external_discovery() {
    if cfg!(not(feature = "dht_integration_tests")) {
        println!("Skipping kademlia_discovery test");
        return;
    }

    let (mut engine_a, tx_a, sink_a) = test_engine::setup_engine();
    let (mut engine_b, tx_b, sink_b) = test_engine::setup_engine();

    let peer_a_id = engine_a.get_local_peer_id();
    let peer_b_id = engine_b.get_local_peer_id();

    // I can a little more while for discovery to work when using dht...
    let seconds = 60;
    let negative_test_seconds = 15;

    // Add profiles to the respective engines.
    tx_a.send(AntennaDomainCommand::SyncProfile {
        profile: PeerProfile {
            display_name: "Alice".to_string(),
        },
    })
    .unwrap();
    tx_b.send(AntennaDomainCommand::SyncProfile {
        profile: PeerProfile {
            display_name: "Bob".to_string(),
        },
    })
    .unwrap();

    // Let discover themselves (should not work)
    let alice_discovers_bob = test_engine::wait_for(&sink_a, negative_test_seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_b_id
        } else {
            false
        }
    });
    let bob_discovers_alice = test_engine::wait_for(&sink_b, negative_test_seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_a_id
        } else {
            false
        }
    });

    // Start listening on both engines.
    engine_a.listen_default().unwrap();
    engine_b.listen_default().unwrap();

    // Both engines mdns are disabled
    engine_a.toggle_local_discovery(false);
    engine_b.toggle_local_discovery(false);

    // Alice's engine has dht enabled, Bob's engine has dht disabled
    engine_a.toggle_external_discovery(true);
    engine_b.toggle_external_discovery(false);

    // Spawn both engines to run plainly.
    tokio::spawn(engine_a.run());
    tokio::spawn(engine_b.run());

    assert!(tokio::try_join!(alice_discovers_bob, bob_discovers_alice,).is_err());

    // Enable Bob's dht
    tx_b.send(AntennaDomainCommand::ToggleExternalDiscovery { toggle: true })
        .unwrap();

    // Let discover themselves (should work)
    let alice_discovers_bob = test_engine::wait_for(&sink_a, seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_b_id
        } else {
            false
        }
    });
    let bob_discovers_alice = test_engine::wait_for(&sink_b, seconds, |e| {
        if let AntennaDomainEvent::PeerDiscovered { peer_id } = e {
            peer_id == &peer_a_id
        } else {
            false
        }
    });

    tokio::try_join!(alice_discovers_bob, bob_discovers_alice,).unwrap();
}

#[tokio::test]
#[serial]
async fn discovery_profile_10_people() {
    let _ = rustls::crypto::aws_lc_rs::default_provider().install_default();

    let peer_names = [
        "Alice", "Bob", "Charlie", "Eve", "Mallory", "Oscar", "Peggy", "Trent", "Victor", "Walter",
    ];
    let seconds = 60;

    let mut engines = Vec::new();
    let mut sinks = Vec::new();
    let mut peer_ids: Vec<String> = Vec::new();
    let mut senders = Vec::new();

    // Setup engine for each peer.
    for name in peer_names {
        let (engine, tx, sink) = test_engine::setup_engine();
        peer_ids.push(engine.get_local_peer_id().to_string());

        // Add profile to the engine.
        tx.send(AntennaDomainCommand::SyncProfile {
            profile: PeerProfile {
                display_name: name.to_string(),
            },
        })
        .unwrap();

        engines.push(engine);
        sinks.push(sink);
        senders.push(tx);
    }

    // Define wait_for checks
    // Each peer waits for every other peer their PeerProfile.
    let checks = test_engine::make_checks_for_each_peers(
        &sinks,
        &peer_ids,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::ProfileAcquired { peer_id, .. } if peer_id == peer
            )
        },
        PeerCheckMode::AllPeers,
    );

    // Start listening on engines.
    for engine in engines.iter_mut() {
        engine.listen_default().unwrap();
    }

    // Spawn engines for each peer
    for engine in engines {
        tokio::spawn(engine.run());
    }

    // Wait for all checks to complete.
    futures::future::try_join_all(checks).await.unwrap();

    drop(senders);
}

#[tokio::test]
async fn restarted_peer_keeps_its_name() {
    let seconds = 60;

    // Arrange
    let bob_keypair = libp2p::identity::Keypair::generate_ed25519();
    let (mut alice_engine, alice_commands, alice_events) = test_engine::setup_engine();
    let (mut bob_engine, bob_commands, bob_events) =
        test_engine::setup_engine_with_keypair(bob_keypair.clone());
    let alice_peer_id = alice_engine.get_local_peer_id();
    let bob_peer_id = bob_engine.get_local_peer_id();

    alice_commands
        .send(AntennaDomainCommand::SyncProfile {
            profile: PeerProfile {
                display_name: "Alice".to_string(),
            },
        })
        .unwrap();
    bob_commands
        .send(AntennaDomainCommand::SyncProfile {
            profile: PeerProfile {
                display_name: "Bob".to_string(),
            },
        })
        .unwrap();
    alice_engine.listen_default().unwrap();
    bob_engine.listen_default().unwrap();
    let alice_acquires_bob_profile = test_engine::wait_for(&alice_events, seconds, |event| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, profile } = event {
            peer_id == &bob_peer_id && profile.display_name == "Bob"
        } else {
            false
        }
    });
    let bob_acquires_alice_profile = test_engine::wait_for(&bob_events, seconds, |event| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, profile } = event {
            peer_id == &alice_peer_id && profile.display_name == "Alice"
        } else {
            false
        }
    });

    tokio::spawn(alice_engine.run());
    let bob_app = tokio::spawn(bob_engine.run());

    tokio::try_join!(alice_acquires_bob_profile, bob_acquires_alice_profile).unwrap();

    // Act
    bob_app.abort();
    let _ = bob_app.await;
    test_engine::wait_for(&alice_events, seconds, |event| {
        if let AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } = event {
            peer_id == &bob_peer_id && *status == PeerConnectionStatus::Disconnected
        } else {
            false
        }
    })
    .await
    .unwrap();

    // Clear Alice's events
    alice_events.events.lock().unwrap().clear();

    let alice_waits_for_bobs_profile = test_engine::wait_for(&alice_events, seconds, |event| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, profile } = event {
            peer_id == &bob_peer_id && profile.display_name == "Bob"
        } else {
            false
        }
    });

    let (mut bob_engine, bob_commands, _bob_events) =
        test_engine::setup_engine_with_keypair(bob_keypair);
    bob_commands
        .send(AntennaDomainCommand::SyncProfile {
            profile: PeerProfile {
                display_name: "Bob".to_string(),
            },
        })
        .unwrap();

    // Assert

    bob_engine.listen_default().unwrap();
    tokio::spawn(bob_engine.run());

    tokio::try_join!(alice_waits_for_bobs_profile).unwrap();
}

// Uses the self-hosted kubo DHT server on the local network (see `IPFS` in `antenna_behavior.rs`),
// never public nodes or relays. Requires that server to be reachable from this machine.
#[tokio::test]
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

    // It waits for 3 minutes (just to be sure).
    let seconds = 180;

    // Add profiles to the respective engines.
    _tx_alice
        .send(AntennaDomainCommand::SyncProfile {
            profile: PeerProfile {
                display_name: "Alice".to_string(),
            },
        })
        .unwrap();
    _tx_bob
        .send(AntennaDomainCommand::SyncProfile {
            profile: PeerProfile {
                display_name: "Bob".to_string(),
            },
        })
        .unwrap();

    // Let them discover themselves
    let wait2 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let wait1 = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });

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

    tokio::try_join!(wait1, wait2).unwrap();
}
