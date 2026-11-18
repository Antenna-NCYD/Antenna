//! Orchestrator-side handle of one agent: sends commands, collects events, asserts on them.

use crate::orchestrator::test_machines::TestMachineInfo;
use crate::protocol::{receive_line, send_line, OrchestratorMessage, TestAgentMessage};
use anyhow::{anyhow, bail, Context};
use rust_lib_antenna::api::antenna_domain_command::AntennaDomainCommand;
use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use std::collections::HashMap;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant};
use tokio::io::BufReader;
use tokio::net::tcp::OwnedWriteHalf;
use tokio::net::TcpStream;
use tokio::sync::oneshot;

const CONNECT_TIMEOUT: Duration = Duration::from_secs(30);
const SETUP_TIMEOUT: Duration = Duration::from_secs(30);
const COMMAND_TIMEOUT: Duration = Duration::from_secs(30);
const POLL_INTERVAL: Duration = Duration::from_millis(200);

type PendingResults = Arc<Mutex<HashMap<u64, oneshot::Sender<Result<(), String>>>>>;

/// Representation of a test agent on a gitlab agent's POV.
/// It does not represent the (test) machine itself, only the software (the test agent, `antenna_test_agent` at `end_to_end/agent/main.rs`) which runs on it .
pub struct TestAgent {
    pub name: &'static str,
    pub display_name: &'static str,
    pub peer_id: String,
    writer: tokio::sync::Mutex<OwnedWriteHalf>,
    domain_events: Arc<Mutex<Vec<AntennaDomainEvent>>>,
    pending: PendingResults,
    connection_closed: Arc<AtomicBool>,
    /// Used to generate unique, thread-safe IDs without using locks
    next_command_id: AtomicU64,
}

impl TestAgent {
    /// Connects to the agent, configures it and waits until it is ready
    pub async fn connect(machine: &TestMachineInfo, port: u16) -> anyhow::Result<TestAgent> {
        let host: String = machine.host();
        let stream: TcpStream = Self::connect_with_retries(&host, port).await?;

        // Disable Nagle's algorithm to reduce latency
        stream.set_nodelay(true)?;

        let (read_half, mut writer) = stream.into_split();
        let mut reader = BufReader::new(read_half);

        // Notify test agent to setup
        send_line(
            &mut writer,
            &OrchestratorMessage::Setup {
                display_name: machine.profile_display_name.to_string(),
                local_discovery: false,
                external_discovery: true,
            },
        )
        .await
        .with_context(|| format!("sending Setup to {host}"))?;

        // The agent may emit domain events before it says it is ready, so we keep them.
        let domain_events: Arc<Mutex<Vec<AntennaDomainEvent>>> = Arc::default();
        let peer_id: String = tokio::time::timeout(SETUP_TIMEOUT, async {
            loop {
                match receive_line::<TestAgentMessage>(&mut reader).await? {
                    Some(TestAgentMessage::Ready { peer_id }) => return Ok(peer_id),
                    Some(TestAgentMessage::Event(event)) => {
                        domain_events.lock().unwrap().push(event)
                    }
                    Some(TestAgentMessage::CommandResult { .. }) => {}
                    None => bail!("connection closed before the agent was ready"),
                }
            }
        })
        .await
        .with_context(|| format!("{host}: the agent was not ready after {SETUP_TIMEOUT:?}"))?
        .with_context(|| format!("{host}: setup failed"))?;

        // Setup hasn't failed
        println!("[{}] ready, peer id {peer_id}", machine.name);

        let pending: PendingResults = Arc::default();
        let connection_closed = Arc::new(AtomicBool::new(false));

        tokio::spawn(Self::listen_incoming_messages(
            machine.name,
            reader,
            domain_events.clone(),
            pending.clone(),
            connection_closed.clone(),
        ));

        Ok(TestAgent {
            name: machine.name,
            display_name: machine.profile_display_name,
            peer_id,
            writer: tokio::sync::Mutex::new(writer),
            domain_events,
            pending,
            connection_closed,
            next_command_id: AtomicU64::new(1),
        })
    }

    async fn connect_with_retries(host: &str, port: u16) -> anyhow::Result<TcpStream> {
        let started = Instant::now();
        loop {
            match TcpStream::connect((host, port)).await {
                Ok(stream) => return Ok(stream),
                Err(error) if started.elapsed() >= CONNECT_TIMEOUT => {
                    bail!("could not connect to the agent at {host}:{port} after {CONNECT_TIMEOUT:?}: {error}")
                }
                Err(_) => tokio::time::sleep(Duration::from_millis(500)).await,
            }
        }
    }

    async fn listen_incoming_messages(
        name: &'static str,
        mut receiver: BufReader<tokio::net::tcp::OwnedReadHalf>,
        domain_events: Arc<Mutex<Vec<AntennaDomainEvent>>>,
        pending: PendingResults,
        connection_closed: Arc<AtomicBool>,
    ) {
        loop {
            match receive_line::<TestAgentMessage>(&mut receiver).await {
                Ok(Some(TestAgentMessage::Event(event))) => {
                    println!("[{name}] event: {event:?}");
                    domain_events.lock().unwrap().push(event);
                }
                Ok(Some(TestAgentMessage::CommandResult { id, result })) => {
                    if let Some(sender) = pending.lock().unwrap().remove(&id) {
                        let _ = sender.send(result);
                    }
                }
                Ok(Some(TestAgentMessage::Ready { .. })) => {}
                Ok(None) => {
                    println!("[{name}] connection closed by the agent");
                    break;
                }
                Err(error) => {
                    println!("[{name}] connection error: {error:#}");
                    break;
                }
            }
        }

        connection_closed.store(true, Ordering::SeqCst);

        // Dropping the senders wakes up whoever waits for a command result.
        pending.lock().unwrap().clear();
    }

    /// Orders the test agent to run `command` and waits for its result.
    pub async fn send(&self, command: AntennaDomainCommand) -> anyhow::Result<()> {
        // Get current 'next' and increment it. Ordering::SeqCst to enforce strict global timeline for all threads.
        let id = self.next_command_id.fetch_add(1, Ordering::SeqCst);

        println!("[{}] command #{id}: {command:?}", self.name);

        let (result_tx, result_rx) = oneshot::channel();
        self.pending.lock().unwrap().insert(id, result_tx);

        {
            let mut writer = self.writer.lock().await;
            send_line(&mut *writer, &OrchestratorMessage::Command { id, command })
                .await
                .with_context(|| format!("{}: could not send the command", self.name))?;
        }

        match tokio::time::timeout(COMMAND_TIMEOUT, result_rx).await {
            // Command successfully processed by test agent
            Ok(Ok(Ok(()))) => Ok(()),

            // Received test agent's reply, but the command failed
            Ok(Ok(Err(error))) => Err(anyhow!("{}: the command failed: {error}", self.name)),

            Ok(Err(_)) => Err(anyhow!(
                "{}: the connection closed while waiting for the command result",
                self.name
            )),

            // Command timed out
            Err(_) => Err(anyhow!(
                "{}: no command result after {COMMAND_TIMEOUT:?}",
                self.name
            )),
        }
    }

    /// Positive assertion: waits until an event matching `matches` arrives.
    pub async fn expect(
        &self,
        what: impl Into<String>,
        timeout: Duration,
        matches: impl Fn(&AntennaDomainEvent) -> bool,
    ) -> anyhow::Result<AntennaDomainEvent> {
        let what = what.into();
        let started = Instant::now();
        loop {
            if let Some(event) = self.find_domain_event(&matches) {
                return Ok(event);
            }
            if self.connection_closed.load(Ordering::SeqCst) {
                bail!(
                    "{}: connection lost while waiting for {what}.{}",
                    self.name,
                    self.loggify_events()
                );
            }
            if started.elapsed() >= timeout {
                bail!(
                    "{}: timed out after {timeout:?} waiting for {what}.{}",
                    self.name,
                    self.loggify_events()
                );
            }
            tokio::time::sleep(POLL_INTERVAL).await;
        }
    }

    /// Negative assertion: fails if an event matching `matches` arrives during `window`.
    pub async fn expect_none(
        &self,
        what: impl Into<String>,
        window: Duration,
        matches: impl Fn(&AntennaDomainEvent) -> bool,
    ) -> anyhow::Result<()> {
        let what = what.into();
        let started = Instant::now();
        loop {
            if let Some(event) = self.find_domain_event(&matches) {
                bail!(
                    "{}: unexpected event while {what}: {event:?}.{}",
                    self.name,
                    self.loggify_events()
                );
            }
            if self.connection_closed.load(Ordering::SeqCst) {
                bail!(
                    "{}: connection lost while {what}.{}",
                    self.name,
                    self.loggify_events()
                );
            }
            if started.elapsed() >= window {
                return Ok(());
            }
            tokio::time::sleep(POLL_INTERVAL).await;
        }
    }

    pub fn clear_domain_events(&self) {
        self.domain_events.lock().unwrap().clear();
    }

    pub async fn terminate(&self) {
        let mut writer = self.writer.lock().await;
        if let Err(error) = send_line(&mut *writer, &OrchestratorMessage::Terminate).await {
            println!("[{}] could not send Terminate: {error:#}", self.name);
        }
    }

    fn find_domain_event(
        &self,
        matches: &impl Fn(&AntennaDomainEvent) -> bool,
    ) -> Option<AntennaDomainEvent> {
        self.domain_events
            .lock()
            .unwrap()
            .iter()
            .find(|event| matches(event))
            .cloned()
    }

    fn loggify_events(&self) -> String {
        let events = self.domain_events.lock().unwrap();
        if events.is_empty() {
            return " No event was received.".to_string();
        }
        let list: Vec<String> = events
            .iter()
            .map(|event| format!("  - {event:?}"))
            .collect();
        format!(" Events received:\n{}", list.join("\n"))
    }
}
