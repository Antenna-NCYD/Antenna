use crate::orchestrator::ssh;

#[derive(Clone, Copy, Debug)]
pub struct TestMachineInfo {
    /// Short name; the machine is reachable at `test-antenna-<name>.lan`.
    pub name: &'static str,
    /// Display name the agent gives to its profile.
    pub profile_display_name: &'static str,
}

impl TestMachineInfo {
    pub fn host(&self) -> String {
        format!("test-antenna-{}{}", self.name, ssh::domain_suffix())
    }
}

pub const ALPHA: TestMachineInfo = TestMachineInfo {
    name: "alpha",
    profile_display_name: "Alpha",
};
pub const BETA: TestMachineInfo = TestMachineInfo {
    name: "beta",
    profile_display_name: "Beta",
};
pub const GAMMA: TestMachineInfo = TestMachineInfo {
    name: "gamma",
    profile_display_name: "Gamma",
};
pub const DELTA: TestMachineInfo = TestMachineInfo {
    name: "delta",
    profile_display_name: "Delta",
};
pub const EPSILON: TestMachineInfo = TestMachineInfo {
    name: "epsilon",
    profile_display_name: "Epsilon",
};
