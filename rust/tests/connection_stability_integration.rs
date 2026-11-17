pub mod shared;

use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::model::peer_connection_status::PeerConnectionStatus;
use serial_test::serial;
use shared::test_engine;
use std::time::Duration;

const CONNECTION_SECONDS: u64 = 30;
const HEALTHY_OBSERVATION: Duration = Duration::from_secs(40);
const RECONNECTION_SECONDS: u64 = 60;

#[tokio::test]
#[serial]
async fn healthy_peers_stay_connected() {
    let _ = rustls::crypto::aws_lc_rs::default_provider().install_default();

    let (mut alice, _alice_tx, alice_sink) = test_engine::setup_engine();
    let (mut bob, _bob_tx, bob_sink) = test_engine::setup_engine();
    let alice_id = alice.get_local_peer_id();
    let bob_id = bob.get_local_peer_id();

    let alice_sees_bob = test_engine::wait_for(&alice_sink, CONNECTION_SECONDS, |e| {
        matches!(
            e,
            AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status }
                if *peer_id == bob_id && *status == PeerConnectionStatus::Direct
        )
    });
    let bob_sees_alice = test_engine::wait_for(&bob_sink, CONNECTION_SECONDS, |e| {
        matches!(
            e,
            AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status }
                if *peer_id == alice_id && *status == PeerConnectionStatus::Direct
        )
    });

    alice.listen_default().unwrap();
    bob.listen_default().unwrap();
    tokio::spawn(alice.run());
    tokio::spawn(bob.run());

    tokio::try_join!(alice_sees_bob, bob_sees_alice).unwrap();

    tokio::time::sleep(HEALTHY_OBSERVATION).await;

    for (sink, other_peer) in [(&alice_sink, &bob_id), (&bob_sink, &alice_id)] {
        let events = sink.events.lock().unwrap();
        let lost_connection = events.iter().any(|e| {
            matches!(
                e,
                AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status }
                    if peer_id == other_peer
                        && matches!(
                            status,
                            PeerConnectionStatus::Disconnected | PeerConnectionStatus::Offline
                        )
            )
        });
        assert!(!lost_connection, "a healthy peer was reported as lost");
    }
}

#[tokio::test]
#[serial]
async fn peer_reconnects_after_its_connections_are_closed() {
    let _ = rustls::crypto::aws_lc_rs::default_provider().install_default();

    let (mut alice, alice_tx, alice_sink) = test_engine::setup_engine();
    let (mut bob, _bob_tx, bob_sink) = test_engine::setup_engine();
    let alice_id = alice.get_local_peer_id();
    let bob_id = bob.get_local_peer_id();

    let alice_sees_bob = test_engine::wait_for(&alice_sink, CONNECTION_SECONDS, |e| {
        matches!(
            e,
            AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status }
                if *peer_id == bob_id && *status == PeerConnectionStatus::Direct
        )
    });
    let bob_sees_alice = test_engine::wait_for(&bob_sink, CONNECTION_SECONDS, |e| {
        matches!(
            e,
            AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status }
                if *peer_id == alice_id && *status == PeerConnectionStatus::Direct
        )
    });

    alice.listen_default().unwrap();
    bob.listen_default().unwrap();
    tokio::spawn(alice.run());
    tokio::spawn(bob.run());

    tokio::try_join!(alice_sees_bob, bob_sees_alice).unwrap();

    alice_tx
        .send(AntennaDomainCommand::CloseAllConnections)
        .unwrap();

    test_engine::wait_for_reconnection(&bob_sink, RECONNECTION_SECONDS, &alice_id)
        .await
        .unwrap();
}
