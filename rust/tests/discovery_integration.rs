pub mod shared;

use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::model::peer_connection_status::PeerConnectionStatus;
use rust_lib_antenna::api::model::peer_info::PeerInfo;
use shared::test_engine;

#[tokio::test]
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

    // Start listening on both engines.
    engine_a.listen_default().unwrap();
    engine_b.listen_default().unwrap();

    // Spawn both engines to run plainly.
    tokio::spawn(engine_a.run());
    tokio::spawn(engine_b.run());

    tokio::try_join!(
        alice_discovers_bob,
        alice_acquires_bob_info,
        bob_discovers_alice,
        bob_acquires_alice_info
    )
    .unwrap();

    println!("Full handshake verified on both ends!");
}

#[tokio::test]
async fn direct_notification_for_each_peer() {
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

    println!("Engines spawned, waiting for discovery...");

    // Let discover themselves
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

    // Direct connection notification for each peer
    let alice_direct_connection_with_bob = test_engine::wait_for(&sink_a, seconds, |e| {
        if let AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } = e {
            *peer_id == peer_b_id && *status == PeerConnectionStatus::Direct
        } else {
            false
        }
    });
    
    let bob_direct_connection_with_alice = test_engine::wait_for(&sink_b, seconds, |e| {
        if let AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } = e {
            *peer_id == peer_a_id && *status == PeerConnectionStatus::Direct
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
        alice_direct_connection_with_bob,
        bob_discovers_alice,
        bob_direct_connection_with_alice
    )
        .unwrap();

    println!("Full handshake verified on both ends!");
}

#[tokio::test]
async fn discovery_peer_info_10_people() {
    let _ = rustls::crypto::aws_lc_rs::default_provider().install_default();
    let (mut engine_alice, _tx_alice, sink_alice) = test_engine::setup_engine();
    let (mut engine_bob, _tx_bob, sink_bob) = test_engine::setup_engine();
    let (mut engine_charlie, _tx_charlie, sink_charlie) = test_engine::setup_engine();
    let (mut engine_eve, _tx_eve, sink_eve) = test_engine::setup_engine();
    let (mut engine_mallory, _tx_mallory, sink_mallory) = test_engine::setup_engine();
    let (mut engine_oscar, _tx_oscar, sink_oscar) = test_engine::setup_engine();
    let (mut engine_peggy, _tx_peggy, sink_peggy) = test_engine::setup_engine();
    let (mut engine_trent, _tx_trent, sink_trent) = test_engine::setup_engine();
    let (mut engine_victor, _tx_victor, sink_victor) = test_engine::setup_engine();
    let (mut engine_walter, _tx_walter, sink_walter) = test_engine::setup_engine();

    let peer_alice_id = engine_alice.get_local_peer_id();
    let peer_bob_id = engine_bob.get_local_peer_id();
    let peer_charlie_id = engine_charlie.get_local_peer_id();
    let peer_eve_id = engine_eve.get_local_peer_id();
    let peer_mallory_id = engine_mallory.get_local_peer_id();
    let peer_oscar_id = engine_oscar.get_local_peer_id();
    let peer_peggy_id = engine_peggy.get_local_peer_id();
    let peer_trent_id = engine_trent.get_local_peer_id();
    let peer_victor_id = engine_victor.get_local_peer_id();
    let peer_walter_id = engine_walter.get_local_peer_id();

    let seconds = 60;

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
    _tx_charlie
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Charlie".to_string(),
            },
        })
        .unwrap();
    _tx_eve
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Eve".to_string(),
            },
        })
        .unwrap();
    _tx_mallory
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Mallory".to_string(),
            },
        })
        .unwrap();
    _tx_oscar
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Oscar".to_string(),
            },
        })
        .unwrap();
    _tx_peggy
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Peggy".to_string(),
            },
        })
        .unwrap();
    _tx_trent
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Trent".to_string(),
            },
        })
        .unwrap();
    _tx_victor
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Victor".to_string(),
            },
        })
        .unwrap();
    _tx_walter
        .send(AntennaDomainCommand::SyncProfile {
            info: PeerInfo {
                display_name: "Walter".to_string(),
            },
        })
        .unwrap();
    

    // Let them discover themselves

    // Alice
    let alice_waits_bob = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let alice_waits_charlie = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_charlie_id
        } else {
            false
        }
    });
    let alice_waits_eve = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_eve_id
        } else {
            false
        }
    });
    let alice_waits_mallory = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_mallory_id
        } else {
            false
        }
    });
    let alice_waits_oscar = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_oscar_id
        } else {
            false
        }
    });
    let alice_waits_peggy = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_peggy_id
        } else {
            false
        }
    });
    let alice_waits_trent = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_trent_id
        } else {
            false
        }
    });
    let alice_waits_victor = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_victor_id
        } else {
            false
        }
    });
    let alice_waits_walter = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_walter_id
        } else {
            false
        }
    });

    // Bob
    let bob_waits_alice = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let bob_waits_charlie = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_charlie_id
        } else {
            false
        }
    });
    let bob_waits_eve = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_eve_id
        } else {
            false
        }
    });
    let bob_waits_mallory = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_mallory_id
        } else {
            false
        }
    });
    let bob_waits_oscar = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_oscar_id
        } else {
            false
        }
    });
    let bob_waits_peggy = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_peggy_id
        } else {
            false
        }
    });
    let bob_waits_trent = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_trent_id
        } else {
            false
        }
    });
    let bob_waits_victor = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_victor_id
        } else {
            false
        }
    });
    let bob_waits_walter = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_walter_id
        } else {
            false
        }
    });

    // Charlie
    let charlie_waits_alice = test_engine::wait_for(&sink_charlie, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let charlie_waits_bob = test_engine::wait_for(&sink_charlie, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let charlie_waits_eve = test_engine::wait_for(&sink_charlie, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_eve_id
        } else {
            false
        }
    });
    let charlie_waits_mallory = test_engine::wait_for(&sink_charlie, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_mallory_id
        } else {
            false
        }
    });
    let charlie_waits_oscar = test_engine::wait_for(&sink_charlie, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_oscar_id
        } else {
            false
        }
    });
    let charlie_waits_peggy = test_engine::wait_for(&sink_charlie, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_peggy_id
        } else {
            false
        }
    });
    let charlie_waits_trent = test_engine::wait_for(&sink_charlie, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_trent_id
        } else {
            false
        }
    });
    let charlie_waits_victor = test_engine::wait_for(&sink_charlie, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_victor_id
        } else {
            false
        }
    });
    let charlie_waits_walter = test_engine::wait_for(&sink_charlie, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_walter_id
        } else {
            false
        }
    });

    // Eve
    let eve_waits_alice = test_engine::wait_for(&sink_eve, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let eve_waits_bob = test_engine::wait_for(&sink_eve, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let eve_waits_charlie = test_engine::wait_for(&sink_eve, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_charlie_id
        } else {
            false
        }
    });
    let eve_waits_mallory = test_engine::wait_for(&sink_eve, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_mallory_id
        } else {
            false
        }
    });
    let eve_waits_oscar = test_engine::wait_for(&sink_eve, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_oscar_id
        } else {
            false
        }
    });
    let eve_waits_peggy = test_engine::wait_for(&sink_eve, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_peggy_id
        } else {
            false
        }
    });
    let eve_waits_trent = test_engine::wait_for(&sink_eve, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_trent_id
        } else {
            false
        }
    });
    let eve_waits_victor = test_engine::wait_for(&sink_eve, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_victor_id
        } else {
            false
        }
    });
    let eve_waits_walter = test_engine::wait_for(&sink_eve, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_walter_id
        } else {
            false
        }
    });

    // Mallory
    let mallory_waits_alice = test_engine::wait_for(&sink_mallory, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let mallory_waits_bob = test_engine::wait_for(&sink_mallory, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let mallory_waits_charlie = test_engine::wait_for(&sink_mallory, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_charlie_id
        } else {
            false
        }
    });
    let mallory_waits_eve = test_engine::wait_for(&sink_mallory, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_eve_id
        } else {
            false
        }
    });
    let mallory_waits_oscar = test_engine::wait_for(&sink_mallory, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_oscar_id
        } else {
            false
        }
    });
    let mallory_waits_peggy = test_engine::wait_for(&sink_mallory, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_peggy_id
        } else {
            false
        }
    });
    let mallory_waits_trent = test_engine::wait_for(&sink_mallory, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_trent_id
        } else {
            false
        }
    });
    let mallory_waits_victor = test_engine::wait_for(&sink_mallory, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_victor_id
        } else {
            false
        }
    });
    let mallory_waits_walter = test_engine::wait_for(&sink_mallory, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_walter_id
        } else {
            false
        }
    });

    // Oscar
    let oscar_waits_alice = test_engine::wait_for(&sink_oscar, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let oscar_waits_bob = test_engine::wait_for(&sink_oscar, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let oscar_waits_charlie = test_engine::wait_for(&sink_oscar, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_charlie_id
        } else {
            false
        }
    });
    let oscar_waits_eve = test_engine::wait_for(&sink_oscar, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_eve_id
        } else {
            false
        }
    });
    let oscar_waits_mallory = test_engine::wait_for(&sink_oscar, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_mallory_id
        } else {
            false
        }
    });
    let oscar_waits_peggy = test_engine::wait_for(&sink_oscar, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_peggy_id
        } else {
            false
        }
    });
    let oscar_waits_trent = test_engine::wait_for(&sink_oscar, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_trent_id
        } else {
            false
        }
    });
    let oscar_waits_victor = test_engine::wait_for(&sink_oscar, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_victor_id
        } else {
            false
        }
    });
    let oscar_waits_walter = test_engine::wait_for(&sink_oscar, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_walter_id
        } else {
            false
        }
    });

    // Peggy
    let peggy_waits_alice = test_engine::wait_for(&sink_peggy, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let peggy_waits_bob = test_engine::wait_for(&sink_peggy, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let peggy_waits_charlie = test_engine::wait_for(&sink_peggy, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_charlie_id
        } else {
            false
        }
    });
    let peggy_waits_eve = test_engine::wait_for(&sink_peggy, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_eve_id
        } else {
            false
        }
    });
    let peggy_waits_mallory = test_engine::wait_for(&sink_peggy, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_mallory_id
        } else {
            false
        }
    });
    let peggy_waits_oscar = test_engine::wait_for(&sink_peggy, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_oscar_id
        } else {
            false
        }
    });
    let peggy_waits_trent = test_engine::wait_for(&sink_peggy, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_trent_id
        } else {
            false
        }
    });
    let peggy_waits_victor = test_engine::wait_for(&sink_peggy, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_victor_id
        } else {
            false
        }
    });
    let peggy_waits_walter = test_engine::wait_for(&sink_peggy, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_walter_id
        } else {
            false
        }
    });

    // Trent
    let trent_waits_alice = test_engine::wait_for(&sink_trent, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let trent_waits_bob = test_engine::wait_for(&sink_trent, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let trent_waits_charlie = test_engine::wait_for(&sink_trent, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_charlie_id
        } else {
            false
        }
    });
    let trent_waits_eve = test_engine::wait_for(&sink_trent, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_eve_id
        } else {
            false
        }
    });
    let trent_waits_mallory = test_engine::wait_for(&sink_trent, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_mallory_id
        } else {
            false
        }
    });
    let trent_waits_oscar = test_engine::wait_for(&sink_trent, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_oscar_id
        } else {
            false
        }
    });
    let trent_waits_peggy = test_engine::wait_for(&sink_trent, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_peggy_id
        } else {
            false
        }
    });
    let trent_waits_victor = test_engine::wait_for(&sink_trent, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_victor_id
        } else {
            false
        }
    });
    let trent_waits_walter = test_engine::wait_for(&sink_trent, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_walter_id
        } else {
            false
        }
    });

    // Victor
    let victor_waits_alice = test_engine::wait_for(&sink_victor, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let victor_waits_bob = test_engine::wait_for(&sink_victor, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let victor_waits_charlie = test_engine::wait_for(&sink_victor, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_charlie_id
        } else {
            false
        }
    });
    let victor_waits_eve = test_engine::wait_for(&sink_victor, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_eve_id
        } else {
            false
        }
    });
    let victor_waits_mallory = test_engine::wait_for(&sink_victor, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_mallory_id
        } else {
            false
        }
    });
    let victor_waits_oscar = test_engine::wait_for(&sink_victor, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_oscar_id
        } else {
            false
        }
    });
    let victor_waits_peggy = test_engine::wait_for(&sink_victor, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_peggy_id
        } else {
            false
        }
    });
    let victor_waits_trent = test_engine::wait_for(&sink_victor, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_trent_id
        } else {
            false
        }
    });
    let victor_waits_walter = test_engine::wait_for(&sink_victor, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_walter_id
        } else {
            false
        }
    });

    // Walter
    let walter_waits_alice = test_engine::wait_for(&sink_walter, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let walter_waits_bob = test_engine::wait_for(&sink_walter, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let walter_waits_charlie = test_engine::wait_for(&sink_walter, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_charlie_id
        } else {
            false
        }
    });
    let walter_waits_eve = test_engine::wait_for(&sink_walter, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_eve_id
        } else {
            false
        }
    });
    let walter_waits_mallory = test_engine::wait_for(&sink_walter, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_mallory_id
        } else {
            false
        }
    });
    let walter_waits_oscar = test_engine::wait_for(&sink_walter, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_oscar_id
        } else {
            false
        }
    });
    let walter_waits_peggy = test_engine::wait_for(&sink_walter, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_peggy_id
        } else {
            false
        }
    });
    let walter_waits_trent = test_engine::wait_for(&sink_walter, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_trent_id
        } else {
            false
        }
    });
    let walter_waits_victor = test_engine::wait_for(&sink_walter, seconds, |e| {
        if let AntennaDomainEvent::PeerInfoAcquired { peer_id, .. } = e {
            *peer_id == peer_victor_id
        } else {
            false
        }
    });

    // Start listening on engines.
    engine_alice.listen_default().unwrap();
    engine_bob.listen_default().unwrap();
    engine_charlie.listen_default().unwrap();
    engine_eve.listen_default().unwrap();
    engine_mallory.listen_default().unwrap();
    engine_oscar.listen_default().unwrap();
    engine_peggy.listen_default().unwrap();
    engine_trent.listen_default().unwrap();
    engine_victor.listen_default().unwrap();
    engine_walter.listen_default().unwrap();

    // Spawn engines to run plainly.
    tokio::spawn(engine_alice.run());
    tokio::spawn(engine_bob.run());
    tokio::spawn(engine_charlie.run());
    tokio::spawn(engine_eve.run());
    tokio::spawn(engine_mallory.run());
    tokio::spawn(engine_oscar.run());
    tokio::spawn(engine_peggy.run());
    tokio::spawn(engine_trent.run());
    tokio::spawn(engine_victor.run());
    tokio::spawn(engine_walter.run());

    tokio::try_join!(
        alice_waits_bob,
        alice_waits_charlie,
        alice_waits_eve,
        alice_waits_mallory,
        alice_waits_oscar,
        alice_waits_peggy,
        alice_waits_trent,
        alice_waits_victor,
        alice_waits_walter,
        bob_waits_alice,
        bob_waits_charlie,
        bob_waits_eve,
        bob_waits_mallory,
        bob_waits_oscar,
        bob_waits_peggy,
        bob_waits_trent,
        bob_waits_victor,
        bob_waits_walter,
        charlie_waits_alice,
        charlie_waits_bob,
        charlie_waits_eve,
        charlie_waits_mallory,
        charlie_waits_oscar,
        charlie_waits_peggy,
        charlie_waits_trent,
        charlie_waits_victor,
        charlie_waits_walter,
        eve_waits_alice,
        eve_waits_bob,
        eve_waits_charlie,
        eve_waits_mallory,
        eve_waits_oscar,
        eve_waits_peggy,
        eve_waits_trent,
        eve_waits_victor,
        eve_waits_walter,
        mallory_waits_alice,
        mallory_waits_bob,
        mallory_waits_charlie,
        mallory_waits_eve,
        mallory_waits_oscar,
        mallory_waits_peggy,
        mallory_waits_trent,
        mallory_waits_victor,
        mallory_waits_walter,
        oscar_waits_alice,
        oscar_waits_bob,
        oscar_waits_charlie,
        oscar_waits_eve,
        oscar_waits_mallory,
        oscar_waits_peggy,
        oscar_waits_trent,
        oscar_waits_victor,
        oscar_waits_walter,
        peggy_waits_alice,
        peggy_waits_bob,
        peggy_waits_charlie,
        peggy_waits_eve,
        peggy_waits_mallory,
        peggy_waits_oscar,
        peggy_waits_trent,
        peggy_waits_victor,
        peggy_waits_walter,
        trent_waits_alice,
        trent_waits_bob,
        trent_waits_charlie,
        trent_waits_eve,
        trent_waits_mallory,
        trent_waits_oscar,
        trent_waits_peggy,
        trent_waits_victor,
        trent_waits_walter,
        victor_waits_alice,
        victor_waits_bob,
        victor_waits_charlie,
        victor_waits_eve,
        victor_waits_mallory,
        victor_waits_oscar,
        victor_waits_peggy,
        victor_waits_trent,
        victor_waits_walter,
        walter_waits_alice,
        walter_waits_bob,
        walter_waits_charlie,
        walter_waits_eve,
        walter_waits_mallory,
        walter_waits_oscar,
        walter_waits_peggy,
        walter_waits_trent,
        walter_waits_victor,
    )
    .unwrap();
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
