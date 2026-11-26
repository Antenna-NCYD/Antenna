//! The orchestrator runs on the Linux runner. It deploys an agent on each test machine,
//! sends it commands, listens to its events, and always cleans up afterwards.

pub mod ssh;
pub mod test_agent;
pub mod test_env;
pub mod test_machines;
