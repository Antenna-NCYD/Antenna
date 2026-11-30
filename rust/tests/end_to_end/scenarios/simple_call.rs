use crate::orchestrator::test_env::TestEnv;
use crate::orchestrator::test_machines::{ALPHA, EPSILON};
use crate::steps::{call_and_accept, discover_each_other, end_call, stay_connected, TWO_MINUTES};
use anyhow::Result;

/// Alpha and beta find each other, stay connected, then call each other one after the other.
pub async fn alpha_and_beta_call_each_other(network: &TestEnv) -> Result<()> {
    let alpha = network.agent(ALPHA);
    let epsilon = network.agent(EPSILON);

    discover_each_other(alpha, epsilon).await?;
    stay_connected(alpha, epsilon, TWO_MINUTES).await?;

    call_and_accept(alpha, epsilon).await?;
    end_call(alpha, epsilon).await?;
    stay_connected(alpha, epsilon, TWO_MINUTES).await?;

    call_and_accept(epsilon, alpha).await?;
    end_call(epsilon, alpha).await
}
