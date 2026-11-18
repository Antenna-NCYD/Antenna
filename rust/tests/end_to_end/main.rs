#![cfg(feature = "end_to_end_tests")]
#![allow(dead_code)]

mod orchestrator;
mod protocol;
mod scenarios;
mod steps;

use crate::orchestrator::test_env::TestEnv;
use crate::orchestrator::test_machines::{ALPHA, EPSILON};
use serial_test::serial;

#[tokio::test]
#[serial]
async fn simple_call_between_alpha_and_beta() {
    let network = TestEnv::deploy(&[ALPHA, EPSILON])
        .await
        .expect("deployment");
    let result = scenarios::simple_call::alpha_and_beta_call_each_other(&network).await;
    // Always clean the machines, even when the scenario failed.
    network.teardown().await;
    result.unwrap();
}
