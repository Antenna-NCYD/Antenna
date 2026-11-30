use crate::orchestrator::test_agent::TestAgent;
use anyhow::Result;
use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::api::model::peer_connection_status::PeerConnectionStatus;
use std::time::Duration;

pub const TWO_MINUTES: Duration = Duration::from_secs(120);
const DISCOVERY_TIMEOUT: Duration = Duration::from_secs(360);
const EVENT_TIMEOUT: Duration = Duration::from_secs(30);
const NEGATIVE_WINDOW: Duration = Duration::from_secs(5);

pub async fn discover_each_other(a: &TestAgent, b: &TestAgent) -> Result<()> {
    tokio::try_join!(
        a.expect(
            format!("to receive the profile of {}", b.name),
            DISCOVERY_TIMEOUT,
            |e| matches!(e, AntennaDomainEvent::ProfileAcquired { peer_id, profile }
                if *peer_id == b.peer_id && profile.display_name == b.display_name),
        ),
        b.expect(
            format!("to receive the profile of {}", a.name),
            DISCOVERY_TIMEOUT,
            |e| matches!(e, AntennaDomainEvent::ProfileAcquired { peer_id, profile }
                if *peer_id == a.peer_id && profile.display_name == a.display_name),
        ),
    )?;
    Ok(())
}

pub async fn stay_connected(a: &TestAgent, b: &TestAgent, duration: Duration) -> Result<()> {
    a.clear_domain_events();
    b.clear_domain_events();
    println!(
        "[orchestrator] {} and {} must stay connected for {duration:?}",
        a.name, b.name
    );
    tokio::try_join!(
        a.expect_none(
            format!("staying connected to {} for {duration:?}", b.name),
            duration,
            |e| lost(e, &b.peer_id),
        ),
        b.expect_none(
            format!("staying connected to {} for {duration:?}", a.name),
            duration,
            |e| lost(e, &a.peer_id),
        ),
    )?;
    Ok(())
}

pub async fn call_and_accept(caller: &TestAgent, callee: &TestAgent) -> Result<()> {
    let offer = format!("e2e-offer-from-{}", caller.name);
    let answer = format!("e2e-answer-from-{}", callee.name);
    caller.clear_domain_events();
    callee.clear_domain_events();

    caller
        .send(AntennaDomainCommand::StartCall {
            peer_id: callee.peer_id.clone(),
            sdp: offer.clone(),
        })
        .await?;
    caller
        .expect(
            format!("to be calling {}", callee.name),
            EVENT_TIMEOUT,
            |e| matches!(e, AntennaDomainEvent::CallingPeer { peer_id } if *peer_id == callee.peer_id),
        )
        .await?;
    callee
        .expect(
            format!("to receive the call offer of {}", caller.name),
            EVENT_TIMEOUT,
            |e| {
                matches!(e, AntennaDomainEvent::ReceivedCallOffer { peer_id, sdp }
                if *peer_id == caller.peer_id && *sdp == offer)
            },
        )
        .await?;
    caller
        .expect(
            format!("to know that {} is ringing", callee.name),
            EVENT_TIMEOUT,
            |e| matches!(e, AntennaDomainEvent::PeerIsRinging { peer_id } if *peer_id == callee.peer_id),
        )
        .await?;
    caller
        .expect_none(
            format!("{} has not accepted yet", callee.name),
            NEGATIVE_WINDOW,
            |e| matches!(e, AntennaDomainEvent::CallAccepted { .. }),
        )
        .await?;

    callee
        .send(AntennaDomainCommand::AcceptCall {
            peer_id: caller.peer_id.clone(),
            sdp: answer.clone(),
        })
        .await?;
    caller
        .expect(
            format!("to be told that {} accepted the call", callee.name),
            EVENT_TIMEOUT,
            |e| {
                matches!(e, AntennaDomainEvent::CallAccepted { peer_id, sdp }
                if *peer_id == callee.peer_id && *sdp == answer)
            },
        )
        .await?;
    Ok(())
}

pub async fn end_call(caller: &TestAgent, callee: &TestAgent) -> Result<()> {
    caller.clear_domain_events();
    callee.clear_domain_events();

    caller
        .send(AntennaDomainCommand::EndCall {
            peer_id: callee.peer_id.clone(),
        })
        .await?;
    // The callee's event is the one that proves the hang-up crossed the network.
    tokio::try_join!(
        caller.expect(
            format!("the call with {} to end", callee.name),
            EVENT_TIMEOUT,
            |e| matches!(e, AntennaDomainEvent::CallEnded { peer_id } if *peer_id == callee.peer_id),
        ),
        callee.expect(
            format!("the call with {} to end", caller.name),
            EVENT_TIMEOUT,
            |e| matches!(e, AntennaDomainEvent::CallEnded { peer_id } if *peer_id == caller.peer_id),
        ),
    )?;
    Ok(())
}

fn lost(event: &AntennaDomainEvent, peer: &str) -> bool {
    match event {
        AntennaDomainEvent::PeerExpired { peer_id } => peer_id == peer,
        AntennaDomainEvent::PeerConnectionStatusChanged { peer_id, status } => {
            peer_id == peer
                && matches!(
                    status,
                    PeerConnectionStatus::Disconnected | PeerConnectionStatus::Offline
                )
        }
        _ => false,
    }
}
