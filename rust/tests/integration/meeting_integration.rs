#[path = "../shared/mod.rs"]
mod shared;

use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::model::peer_profile::PeerProfile;
use shared::test_engine;

#[tokio::test]
async fn meeting_calling() {
    let _ = rustls::crypto::aws_lc_rs::default_provider().install_default();
    let (mut engine_alice, _tx_alice, sink_alice) = test_engine::setup_engine();
    let (mut engine_bob, _tx_bob, sink_bob) = test_engine::setup_engine();

    let peer_alice_id = engine_alice.get_local_peer_id();
    let peer_bob_id = engine_bob.get_local_peer_id();

    let seconds = 20;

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

    // Spawn both engines to run plainly.
    tokio::spawn(engine_alice.run());
    tokio::spawn(engine_bob.run());

    tokio::try_join!(wait1, wait2).unwrap();

    // Sequence :
    // 1. Alice is calling Bob
    // 2. Bob received the call and it's ringing. Sends confirmation to Alice.
    // 3. Alice receives the confirmation from Bob that's ringing.
    // 4. Bob accepts the call.
    // 5. Alice has confirmation that Bob has accepted the call.
    // 6. Alice ends the call.
    // 7. Both receives event that the call has ended.

    let wait3 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::CallingPeer { peer_id } = e {
            peer_id == &peer_bob_id
        } else {
            false
        }
    });
    let wait4 = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::ReceivedCallOffer { peer_id, .. } = e {
            peer_id == &peer_alice_id
        } else {
            false
        }
    });
    let wait5 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerIsRinging { peer_id, .. } = e {
            peer_id == &peer_bob_id
        } else {
            false
        }
    });

    // Alice is calling Bob
    _tx_alice
        .send(AntennaDomainCommand::StartCall {
            peer_id: peer_bob_id.to_string(),
            sdp: "".to_string(),
        })
        .unwrap();

    tokio::try_join!(wait3, wait4, wait5).unwrap();

    _tx_bob
        .send(AntennaDomainCommand::AcceptCall {
            peer_id: peer_alice_id.to_string(),
            sdp: "".to_string(),
        })
        .unwrap();

    let bob_accepts_call = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::CallAccepted { peer_id, .. } = e {
            peer_id == &peer_bob_id
        } else {
            false
        }
    });

    tokio::try_join!(bob_accepts_call).unwrap();

    _tx_alice
        .send(AntennaDomainCommand::EndCall {
            peer_id: peer_bob_id.to_string(),
        })
        .unwrap();

    let wait6 = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::CallEnded { peer_id, .. } = e {
            peer_id == &peer_alice_id
        } else {
            false
        }
    });
    let wait7 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::CallEnded { peer_id, .. } = e {
            peer_id == &peer_bob_id
        } else {
            false
        }
    });

    tokio::try_join!(wait6, wait7).unwrap();
}

#[tokio::test]
async fn meeting_refuse_call() {
    let (mut engine_alice, _tx_alice, sink_alice) = test_engine::setup_engine();
    let (mut engine_bob, _tx_bob, sink_bob) = test_engine::setup_engine();

    let peer_alice_id = engine_alice.get_local_peer_id();
    let peer_bob_id = engine_bob.get_local_peer_id();

    let seconds = 20;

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
    let wait1 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let wait2 = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });

    // Start listening on both engines.
    engine_alice.listen_default().unwrap();
    engine_bob.listen_default().unwrap();

    // Spawn both engines to run plainly.
    tokio::spawn(engine_alice.run());
    tokio::spawn(engine_bob.run());

    tokio::try_join!(wait1, wait2).unwrap();

    // Sequence :
    // 1. Alice is calling Bob
    // 2. Bob received the call and it's ringing. Sends confirmation to Alice.
    // 3. Alice receives the confirmation from Bob that's ringing.
    // 4. Bob refuses the call.
    // 5. Alice has confirmation that Bob has refused the call.

    // Alice is calling Bob
    _tx_alice
        .send(AntennaDomainCommand::StartCall {
            peer_id: peer_bob_id.to_string(),
            sdp: "".to_string(),
        })
        .unwrap();

    let wait3 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::CallingPeer { peer_id } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let wait4 = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::ReceivedCallOffer { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let wait5 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerIsRinging { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });

    tokio::try_join!(wait3, wait4, wait5).unwrap();

    // Bob refuses call offer from Alice
    _tx_bob
        .send(AntennaDomainCommand::EndCall {
            peer_id: peer_alice_id.to_string(),
        })
        .unwrap();

    test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::CallEnded { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    })
    .await
    .unwrap();
}

#[tokio::test]
async fn meeting_cancel_call() {
    let (mut engine_alice, _tx_alice, sink_alice) = test_engine::setup_engine();
    let (mut engine_bob, _tx_bob, sink_bob) = test_engine::setup_engine();

    let peer_alice_id = engine_alice.get_local_peer_id();
    let peer_bob_id = engine_bob.get_local_peer_id();

    let seconds = 20;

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
    let alice_discovers_bob = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let bob_discovers_alice = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });

    // Start listening on both engines.
    engine_alice.listen_default().unwrap();
    engine_bob.listen_default().unwrap();

    // Spawn both engines to run plainly.
    tokio::spawn(engine_alice.run());
    tokio::spawn(engine_bob.run());

    tokio::try_join!(alice_discovers_bob, bob_discovers_alice).unwrap();

    // Sequence :
    // 1. Alice is calling Bob
    // 2. Bob received the call and it's ringing. Sends confirmation to Alice.
    // 3. Alice receives the confirmation from Bob that's ringing.
    // 4. Alice cancels the call.
    // 5. Bob has confirmation that Alice has canceled the call.

    // Alice is calling Bob
    _tx_alice
        .send(AntennaDomainCommand::StartCall {
            peer_id: peer_bob_id.to_string(),
            sdp: "".to_string(),
        })
        .unwrap();

    let wait3 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::CallingPeer { peer_id } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });
    let wait4 = test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::ReceivedCallOffer { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    });
    let wait5 = test_engine::wait_for(&sink_alice, seconds, |e| {
        if let AntennaDomainEvent::PeerIsRinging { peer_id, .. } = e {
            *peer_id == peer_bob_id
        } else {
            false
        }
    });

    tokio::try_join!(wait3, wait4, wait5).unwrap();

    // Alice cancels the call
    _tx_alice
        .send(AntennaDomainCommand::EndCall {
            peer_id: peer_bob_id.to_string(),
        })
        .unwrap();

    test_engine::wait_for(&sink_bob, seconds, |e| {
        if let AntennaDomainEvent::CallEnded { peer_id, .. } = e {
            *peer_id == peer_alice_id
        } else {
            false
        }
    })
    .await
    .unwrap();
}
