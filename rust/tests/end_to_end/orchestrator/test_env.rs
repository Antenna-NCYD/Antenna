use anyhow::bail;
use crate::orchestrator::ssh;
use crate::orchestrator::test_agent::TestAgent;
use crate::orchestrator::test_machines::TestMachineInfo;

struct Deployment {
    host: String,
    dir: String,
}

/// The agents of one scenario.
///
/// Call [`TestEnv::teardown`] when the scenario is over. If the test panics before that,
/// `Drop` kills and deletes the agents anyway.
pub struct TestEnv {
    agents: Vec<TestAgent>,
    deployments: Vec<Deployment>,
    cleaned_up: bool,
}

impl TestEnv {
    /// Deploys and starts an agent on every machine. On failure, everything is cleaned up.
    pub async fn deploy(machines: &[TestMachineInfo]) -> anyhow::Result<TestEnv> {
        let dir: String = ssh::remote_dir();
        let port: u16 = ssh::agent_port();
        
        let mut test_env = TestEnv {
            agents: Vec::new(),
            // Registered before deploying, so a half-done deployment is cleaned too.
            deployments: machines
                .iter()
                .map(|machine| Deployment {
                    host: machine.host(),
                    dir: dir.clone(),
                })
                .collect(),
            cleaned_up: false,
        };

        // Collect results
        let results = futures::future::join_all(machines.iter().map(|machine| async {
            let host = machine.host();
            println!("[{}] deploying to {host}", machine.name);
            ssh::deploy(&host, &dir, port).await?;
            TestAgent::connect(machine, port).await
        }))
            .await;

        // Collect errors
        let mut errors = Vec::new();
        for result in results {
            match result {
                Ok(agent) => test_env.agents.push(agent),
                Err(error) => errors.push(format!("{error:#}")),
            }
        }
        if !errors.is_empty() {
            test_env.teardown().await;
            bail!("deployment failed:\n{}", errors.join("\n"));
        }
        
        Ok(test_env)
    }
    
    pub fn agent(&self, machine: TestMachineInfo) -> &TestAgent {
        self.agents
            .iter()
            .find(|agent| agent.name == machine.name)
            .unwrap_or_else(|| panic!("{} was not deployed in this network", machine.name))
    }

    /// Tells the agents to stop, then kills them and deletes their files.
    pub async fn teardown(mut self) {
        for agent in &self.agents {
            agent.terminate().await;
        }
        tokio::time::sleep(std::time::Duration::from_secs(1)).await;
        futures::future::join_all(
            self.deployments
                .iter()
                .map(|deployment| ssh::cleanup(&deployment.host, &deployment.dir)),
        )
            .await;
        self.cleaned_up = true;
    }
}

// In case there's a panic, we tear down the environment and connections.
impl Drop for TestEnv {
    fn drop(&mut self) {
        if self.cleaned_up {
            return;
        }
        println!("[orchestrator] the network was not torn down, cleaning up");
        for deployment in &self.deployments {
            ssh::cleanup_blocking(&deployment.host, &deployment.dir);
        }
    }
}