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
#[serial]
async fn disconnect_notification_when_connection_closed() {
    let _ = rustls::crypto::aws_lc_rs::default_provider().install_default();

    let peer_names = [
        "Alice", "Bob", "Charlie", "Eve", "Mallory", "Oscar", "Peggy", "Trent", "Victor", "Walter",
    ];
    let seconds = 40;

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
    let checks_profiles = test_engine::make_checks_for_each_peers(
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
    let checks_direct_connections = test_engine::make_checks_for_each_peers(
        &sinks,
        &peer_ids,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } if peer_id == peer &&
                    *status == PeerConnectionStatus::Direct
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
    futures::future::try_join_all(checks_profiles)
        .await
        .unwrap();
    futures::future::try_join_all(checks_direct_connections)
        .await
        .unwrap();

    // -- Stop listening, disable mdns, and close connection for half of the peers --
    let (_, second_half_sinks) = sinks.split_at(peer_ids.len() / 2);
    let (first_half_peer_id, _) = peer_ids.split_at(peer_ids.len() / 2);
    let (first_half_senders, _) = senders.split_at(peer_ids.len() / 2);

    // Only the second half of peers (still online) must notice the first half going away.
    let checks_disconnect_notification = test_engine::make_checks_for_sinks_for_all_other_peers(
        &second_half_sinks, // The second half of peers checks for disconnect event from the first half
        &first_half_peer_id,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } if peer_id == peer &&
                    *status == PeerConnectionStatus::Disconnected
            )
        },
        PeerCheckMode::AtLeastOnePeer,
    );

    // First half of peers: Stops mdns, listeners, and close connections
    for tx in first_half_senders {
        let _ = tx.send(AntennaDomainCommand::ToggleLocalDiscovery { toggle: false });
        let _ = tx.send(AntennaDomainCommand::ToggleListenners { toggle: false });
        let _ = tx.send(AntennaDomainCommand::CloseAllConnections);
    }

    // Wait for checks to complete
    futures::future::try_join_all(checks_disconnect_notification)
        .await
        .unwrap();

    drop(senders);
}

#[tokio::test]
#[serial]
async fn offline_notification_when_connection_closed() {
    let _ = rustls::crypto::aws_lc_rs::default_provider().install_default();

    let peer_names = [
        "Alice", "Bob", "Charlie", "Eve", "Mallory", "Oscar", "Peggy", "Trent", "Victor", "Walter",
    ];
    let seconds = 40;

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
    let checks_profiles = test_engine::make_checks_for_each_peers(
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
    let checks_direct_connections = test_engine::make_checks_for_each_peers(
        &sinks,
        &peer_ids,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } if peer_id == peer &&
                    *status == PeerConnectionStatus::Direct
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
    futures::future::try_join_all(checks_profiles)
        .await
        .unwrap();
    futures::future::try_join_all(checks_direct_connections)
        .await
        .unwrap();

    // -- Stop listening, disable mdns, and close connection for half of the peers --
    let (_, second_half_sinks) = sinks.split_at(peer_ids.len() / 2);
    let (first_half_peer_id, _) = peer_ids.split_at(peer_ids.len() / 2);
    let (first_half_senders, _) = senders.split_at(peer_ids.len() / 2);

    // Only the second half of peers (still online) must notice the first half going away.
    let checks_disconnect_notification = test_engine::make_checks_for_sinks_for_all_other_peers(
        &second_half_sinks, // The second half of peers checks for disconnect event from the first half
        &first_half_peer_id,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } if peer_id == peer &&
                    *status == PeerConnectionStatus::Offline
            )
        },
        PeerCheckMode::AtLeastOnePeer,
    );

    // First half of peers: Stops mdns, listeners, and close connections
    for tx in first_half_senders {
        let _ = tx.send(AntennaDomainCommand::ToggleLocalDiscovery { toggle: false });
        let _ = tx.send(AntennaDomainCommand::ToggleListenners { toggle: false });
        let _ = tx.send(AntennaDomainCommand::CloseAllConnections);
    }

    // Wait for checks to complete
    futures::future::try_join_all(checks_disconnect_notification)
        .await
        .unwrap();

    drop(senders);
}

#[tokio::test]
#[serial]
async fn direct_connection_notification_10_people() {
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
    let checks_profiles = test_engine::make_checks_for_each_peers(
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
    let checks_direct_connections = test_engine::make_checks_for_each_peers(
        &sinks,
        &peer_ids,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } if peer_id == peer &&
                    *status == PeerConnectionStatus::Direct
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
    futures::future::try_join_all(checks_profiles)
        .await
        .unwrap();
    futures::future::try_join_all(checks_direct_connections)
        .await
        .unwrap();

    drop(senders);
}

#[tokio::test]
async fn direct_connection_notification_for_each_peer() {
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
}

#[tokio::test]
#[serial]
async fn offline_notification_when_too_many_errors() {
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
    let checks_profiles = test_engine::make_checks_for_each_peers(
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
    let checks_direct_connections = test_engine::make_checks_for_each_peers(
        &sinks,
        &peer_ids,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } if peer_id == peer &&
                    *status == PeerConnectionStatus::Direct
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
    // Wait for all checks to complete.
    futures::future::try_join_all(checks_profiles)
        .await
        .unwrap();
    futures::future::try_join_all(checks_direct_connections)
        .await
        .unwrap();

    // -- Stop listening, disable mdns, and close connection for half of the peers --
    let (_, second_half_sinks) = sinks.split_at(peer_ids.len() / 2);
    let (first_half_peer_id, _) = peer_ids.split_at(peer_ids.len() / 2);
    let (first_half_senders, second_half_senders) = senders.split_at(peer_ids.len() / 2);

    // Only the second half of peers (still online) must notice the first half going away.
    let checks_offline_notification = test_engine::make_checks_for_sinks_for_all_other_peers(
        &second_half_sinks, // The second half of peers checks for disconnect event from the first half
        &first_half_peer_id,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } if peer_id == peer &&
                    *status == PeerConnectionStatus::Offline
            )
        },
        PeerCheckMode::AtLeastOnePeer,
    );

    // First half of peers: Stops mdns and listeners, and closes active connections
    for tx in first_half_senders {
        let _ = tx.send(AntennaDomainCommand::ToggleLocalDiscovery { toggle: false });
        let _ = tx.send(AntennaDomainCommand::ToggleListenners { toggle: false });
        let _ = tx.send(AntennaDomainCommand::CloseAllConnections);
    }

    tokio::time::sleep(std::time::Duration::from_millis(200)).await;

    // The other half tries to contact them. It doesn't matter what is sent
    // The second half of peers tries to contact the first half
    for tx in second_half_senders.iter() {
        for peer_id in first_half_peer_id {
            let _ = tx.send(AntennaDomainCommand::StartCall {
                peer_id: peer_id.clone(),
                sdp: "test".to_string(),
            });
            let _ = tx.send(AntennaDomainCommand::StartCall {
                peer_id: peer_id.clone(),
                sdp: "test".to_string(),
            });
            let _ = tx.send(AntennaDomainCommand::StartCall {
                peer_id: peer_id.clone(),
                sdp: "test".to_string(),
            });
        }
    }

    // Wait for checks to complete
    futures::future::try_join_all(checks_offline_notification)
        .await
        .unwrap();

    drop(senders);
}

#[tokio::test]
#[serial]
async fn offline_notification_with_errors_and_no_connection_close() {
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
    let checks_profiles = test_engine::make_checks_for_each_peers(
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
    let checks_direct_connections = test_engine::make_checks_for_each_peers(
        &sinks,
        &peer_ids,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } if peer_id == peer &&
                    *status == PeerConnectionStatus::Direct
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
    // Wait for all checks to complete.
    futures::future::try_join_all(checks_profiles)
        .await
        .unwrap();
    futures::future::try_join_all(checks_direct_connections)
        .await
        .unwrap();

    // -- Stop listening, disable mdns, and close connection for half of the peers --
    let (_, second_half_sinks) = sinks.split_at(peer_ids.len() / 2);
    let (first_half_peer_id, _) = peer_ids.split_at(peer_ids.len() / 2);
    let (first_half_senders, second_half_senders) = senders.split_at(peer_ids.len() / 2);

    // Only the second half of peers (still online) must notice the first half going away.
    let checks_disconnect_notification = test_engine::make_checks_for_sinks_for_all_other_peers(
        &second_half_sinks, // The second half of peers checks for disconnect event from the first half
        &first_half_peer_id,
        seconds,
        |e, peer| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } if peer_id == peer &&
                    *status == PeerConnectionStatus::Offline
            )
        },
        PeerCheckMode::AtLeastOnePeer,
    );

    // First half of peers: Stops mdns and listeners, and closes active connections
    for tx in first_half_senders {
        let _ = tx.send(AntennaDomainCommand::ToggleLocalDiscovery { toggle: false });
        let _ = tx.send(AntennaDomainCommand::ToggleListenners { toggle: false });
        //let _ = tx.send(AntennaDomainCommand::CloseAllConnections);
    }

    tokio::time::sleep(std::time::Duration::from_millis(200)).await;

    // The other half tries to contact them. It doesn't matter what is sent
    // The second half of peers tries to contact the first half
    for tx in second_half_senders.iter() {
        for peer_id in first_half_peer_id {
            let _ = tx.send(AntennaDomainCommand::StartCall {
                peer_id: peer_id.clone(),
                sdp: "test".to_string(),
            });
            let _ = tx.send(AntennaDomainCommand::StartCall {
                peer_id: peer_id.clone(),
                sdp: "test".to_string(),
            });
            let _ = tx.send(AntennaDomainCommand::StartCall {
                peer_id: peer_id.clone(),
                sdp: "test".to_string(),
            });
        }
    }

    // Wait for checks to complete
    futures::future::try_join_all(checks_disconnect_notification)
        .await
        .unwrap();

    drop(senders);
}
