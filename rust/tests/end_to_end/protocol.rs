//! Wire protocol between the orchestrator (Linux runner) and the test agents (test machines).
#![allow(dead_code)]

use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use serde::de::DeserializeOwned;
use serde::{Deserialize, Serialize};
use tokio::io::{AsyncBufRead, AsyncBufReadExt, AsyncWrite, AsyncWriteExt};

/// Default TCP port the agent listens on.
pub const DEFAULT_AGENT_PORT: u16 = 47800;

#[derive(Serialize, Deserialize, Debug)]
pub enum OrchestratorMessage {
    /// Creates the engine. Must be the first message.
    Setup {
        display_name: String,
        local_discovery: bool,
        external_discovery: bool,
    },
    Command {
        id: u64,
        command: AntennaDomainCommand,
    },
    /// The test agent exits right after receiving it.
    Terminate,
}

#[derive(Serialize, Deserialize, Debug)]
pub enum TestAgentMessage {
    Ready { peer_id: String },
    CommandResult { id: u64, result: Result<(), String> },
    Event(AntennaDomainEvent),
}

pub async fn send_line<T: Serialize>(
    writer: &mut (impl AsyncWrite + Unpin),
    message: &T,
) -> anyhow::Result<()> {
    let mut line = serde_json::to_vec(message)?;
    line.push(b'\n');
    writer.write_all(&line).await?;
    writer.flush().await?;
    Ok(())
}

/// Reads the next message. `None` means the other side closed the connection.
pub async fn receive_line<T: DeserializeOwned>(
    reader: &mut (impl AsyncBufRead + Unpin),
) -> anyhow::Result<Option<T>> {
    let mut line = String::new();
    loop {
        line.clear();
        if reader.read_line(&mut line).await? == 0 {
            return Ok(None);
        }
        let trimmed = line.trim();
        if trimmed.is_empty() {
            continue;
        }
        return Ok(Some(serde_json::from_str(trimmed)?));
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use tokio::io::BufReader;

    #[tokio::test]
    async fn messages_round_trip_over_json_lines() {
        let mut buffer: Vec<u8> = Vec::new();
        send_line(
            &mut buffer,
            &OrchestratorMessage::Command {
                id: 7,
                command: AntennaDomainCommand::StartCall {
                    peer_id: "peer".to_string(),
                    sdp: "offer".to_string(),
                },
            },
        )
        .await
        .unwrap();
        send_line(&mut buffer, &OrchestratorMessage::Terminate)
            .await
            .unwrap();
        send_line(
            &mut buffer,
            &TestAgentMessage::Event(AntennaDomainEvent::CallEnded {
                peer_id: "peer".to_string(),
            }),
        )
        .await
        .unwrap();

        let mut reader = BufReader::new(buffer.as_slice());
        match receive_line::<OrchestratorMessage>(&mut reader).await {
            Ok(Some(OrchestratorMessage::Command {
                id: 7,
                command: AntennaDomainCommand::StartCall { peer_id, sdp },
            })) => {
                assert_eq!(peer_id, "peer");
                assert_eq!(sdp, "offer");
            }
            other => panic!("unexpected message: {other:?}"),
        }
        assert!(matches!(
            receive_line::<OrchestratorMessage>(&mut reader).await,
            Ok(Some(OrchestratorMessage::Terminate))
        ));
        assert!(matches!(
            receive_line::<TestAgentMessage>(&mut reader).await,
            Ok(Some(TestAgentMessage::Event(
                AntennaDomainEvent::CallEnded { .. }
            )))
        ));
        assert!(receive_line::<TestAgentMessage>(&mut reader)
            .await
            .unwrap()
            .is_none());
    }
}
