use anyhow::{bail, Context};
use std::process::Stdio;
use std::time::Duration;
use tokio::process::Command;

/// Path of the agent binary built by cargo for this test run.
pub const AGENT_BINARY: &str = env!("CARGO_BIN_EXE_antenna_test_agent");

const AGENT_FILE: &str = "antenna_test_agent";

const SSH_OPTIONS: [&str; 12] = [
    "-o",
    "BatchMode=yes",
    "-o",
    // Their ip might change
    "StrictHostKeyChecking=no",
    "-o",
    "UserKnownHostsFile=/dev/null",
    "-o",
    "GlobalKnownHostsFile=/dev/null",
    "-o",
    "LogLevel=ERROR",
    "-o",
    "ConnectTimeout=10",
];

/// If `E2E_SSH_KEY`, a private key, is specified in the environment, it uses it.
/// Otherwise, it uses the default keys and the ssh agent of the user running the tests.
fn ssh_options() -> Vec<String> {
    let mut options: Vec<String> = SSH_OPTIONS
        .iter()
        .map(|option| option.to_string())
        .collect();
    if let Some(key) = std::env::var("E2E_SSH_KEY")
        .ok()
        .filter(|key| !key.is_empty())
    {
        options.extend([
            "-i".to_string(),
            key,
            "-o".to_string(),
            "IdentitiesOnly=yes".to_string(),
        ]);
    }
    options
}

const DEFAULT_SSH_USER: &str = "root";

/// The user is `E2E_SSH_USER`, `root` by default.
fn target(host: &str) -> String {
    let user: String = std::env::var("E2E_SSH_USER")
        .ok()
        .filter(|user| !user.is_empty())
        .unwrap_or_else(|| DEFAULT_SSH_USER.to_string());
    format!("{user}@{host}")
}

/// Unique id of this run, so the files of different runs never collide.
pub fn run_id() -> String {
    std::env::var("CI_JOB_ID").unwrap_or_else(|_| {
        std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .map(|duration| duration.as_secs())
            .unwrap_or(0)
            .to_string()
    })
}

pub fn remote_dir() -> String {
    format!("/tmp/antenna-e2e-{}", run_id())
}

/// Uses `E2E_AGENT_PORT` if specified in the environment, or 47800 by default.
pub fn agent_port() -> u16 {
    std::env::var("E2E_AGENT_PORT")
        .ok()
        .and_then(|port| port.parse().ok())
        .unwrap_or(47800)
}

/// Uses `E2E_DOMAIN_SUFFIX` if specified in the environment, or `.lan` by default.
pub fn domain_suffix() -> String {
    std::env::var("E2E_DOMAIN_SUFFIX").unwrap_or_else(|_| ".lan".to_string())
}

async fn run(mut command: Command, description: &str, timeout: Duration) -> anyhow::Result<String> {
    command
        .stdin(Stdio::null())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .kill_on_drop(true);

    let output = tokio::time::timeout(timeout, command.output())
        .await
        .with_context(|| format!("{description}: timed out after {timeout:?}"))?
        .with_context(|| format!("{description}: could not run the command"))?;

    if !output.status.success() {
        let stderr = String::from_utf8_lossy(&output.stderr);
        bail!(
            "{description}: failed with {}: {}",
            output.status,
            stderr.trim()
        );
    }

    Ok(String::from_utf8_lossy(&output.stdout).into_owned())
}

pub async fn ssh(host: &str, script: &str) -> anyhow::Result<String> {
    let mut command = Command::new("ssh");
    command.args(ssh_options()).arg(target(host)).arg(script);
    run(
        command,
        &format!("ssh {} `{script}`", target(host)),
        Duration::from_secs(60),
    )
    .await
}

async fn scp(local: &str, host: &str, remote: &str) -> anyhow::Result<()> {
    let mut command = Command::new("scp");
    command
        .args(ssh_options())
        .arg(local)
        .arg(format!("{}:{remote}", target(host)));
    run(
        command,
        &format!("scp to {}", target(host)),
        Duration::from_secs(180),
    )
    .await?;
    Ok(())
}

/// Copies the test agent to `host` (test machine) and starts it in the background.
pub async fn deploy(host: &str, dir: &str, port: u16) -> anyhow::Result<()> {
    // Clears a previous run. The `[a]` keeps pkill from matching the shell running this very command.
    ssh(
        host,
        &format!("pkill -f '[a]ntenna_test_agent'; rm -rf {dir}; mkdir -p {dir}"),
    )
    .await?;

    // Send the executable binary
    scp(AGENT_BINARY, host, &format!("{dir}/{AGENT_FILE}")).await?;

    // Make the binary executable
    ssh(host, &format!("chmod +x {dir}/{AGENT_FILE}")).await?;
    ssh(
        host,
        &format!(
            "cd {dir} && (setsid nohup ./{AGENT_FILE} --port {port} > agent.log 2>&1 < /dev/null & echo $! > agent.pid)"
        ),
    )
    .await?;
    Ok(())
}

fn cleanup_script(dir: &str) -> String {
    format!(
        "kill $(cat {dir}/agent.pid 2>/dev/null) 2>/dev/null; pkill -f '[a]ntenna_test_agent'; rm -rf {dir}; true"
    )
}

fn print_log(host: &str, log: &str) {
    println!("===== agent log of {host} =====\n{log}\n===== end of agent log of {host} =====");
}

/// Prints the agent log, kills the agent and deletes its files. Never fails.
pub async fn cleanup(host: &str, dir: &str) {
    match ssh(host, &format!("cat {dir}/agent.log 2>/dev/null; true")).await {
        Ok(log) => print_log(host, &log),
        Err(error) => println!("[cleanup] could not read the log of {host}: {error:#}"),
    }
    if let Err(error) = ssh(host, &cleanup_script(dir)).await {
        println!("[cleanup] could not clean {host}: {error:#}");
    }
}

/// Same as [`cleanup`], without needing an async runtime (used when a test panicked).
pub fn cleanup_blocking(host: &str, dir: &str) {
    let run_blocking = |script: String| {
        std::process::Command::new("ssh")
            .args(ssh_options())
            .arg(target(host))
            .arg(script)
            .stdin(Stdio::null())
            .output()
    };
    match run_blocking(format!("cat {dir}/agent.log 2>/dev/null; true")) {
        Ok(output) => print_log(host, &String::from_utf8_lossy(&output.stdout)),
        Err(error) => println!("[cleanup] could not read the log of {host}: {error}"),
    }
    if let Err(error) = run_blocking(cleanup_script(dir)) {
        println!("[cleanup] could not clean {host}: {error}");
    }
}
