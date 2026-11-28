#[path = "../shared/mod.rs"]
mod shared;

use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::model::peer_profile::PeerProfile;
use shared::test_engine;

#[tokio::test]
async fn direct_message_is_received_by_bob_and_ack_to_alice() {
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

    println!("Alice = {peer_alice_id}");
    println!("Bob = {peer_bob_id}");
    println!("les 2 engines demarrés! En attente de discovery...\n");

    //before sending a message, Alice and Bob should discover themselves
    let alice_knows_bob = test_engine::wait_for(&sink_alice, seconds, |event| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, profile } = event {
            peer_id == &peer_bob_id && profile.display_name == "Bob"
        } else {
            false
        }
    });

    let bob_knows_alice = test_engine::wait_for(&sink_bob, seconds, |event| {
        if let AntennaDomainEvent::ProfileAcquired { peer_id, profile } = event {
            peer_id == &peer_alice_id && profile.display_name == "Alice"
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

    tokio::try_join!(alice_knows_bob, bob_knows_alice).unwrap();
    println!("Découverte terminée : Alice et Bob sont connectés.\n");

    //sequence :
    // 1. Alice envoie un message direct à Bob.
    // 2. Bob reçoit le contenu du message.
    // 3. Bob retourne automatiquement un ACK.
    // 4. Alice reçoit l'ACK.

    //Alice send a message to Bob
    let message_id = "message-alice-to-bo-001".to_string();
    let content = "Allô mon ami Bob 🤪☻😜!".to_string();

    println!("Alice envoie le messsage à Bob: {:?}", content);

    _tx_alice
        .send(AntennaDomainCommand::SendPrivateMessage {
            peer_id: peer_bob_id.to_string(),
            conversation_id: "".to_string(),
            message_id: message_id.clone(),
            content: content.clone(),
            sent_at: 0,
        })
        .unwrap();

    //Bob is notified that Alice's message has arrived
    let bob_received_message = test_engine::wait_for(&sink_bob, seconds, |event| {
        if let AntennaDomainEvent::PrivateMessageReceived {
            peer_id,
            message_id: received_message_id,
            content: received_content,
            ..
        } = event
        {
            println!("Événement observé côté Bob : {event:?}");

            peer_id == &peer_alice_id
                && received_message_id == &message_id
                && received_content == &content
        } else {
            false
        }
    });

    //Alice receive the confirmation that the message has reached Bob
    let alice_received_ack = test_engine::wait_for(&sink_alice, seconds, |event| {
        if let AntennaDomainEvent::PrivateMessageAcknowledged {
            peer_id,
            message_id: ack_message_id,
        } = event
        {
            println!("Événement observé côté Alice : {event:?}\n");

            peer_id == &peer_bob_id && ack_message_id == &message_id
        } else {
            false
        }
    });

    //Bob receive the message ang Alice receive the ACK
    tokio::try_join!(bob_received_message, alice_received_ack).unwrap();
}
