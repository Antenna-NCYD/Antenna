use std::sync::OnceLock;
use tokio::runtime::Runtime;

/// Runtime globally accessible, thread-safe
static RUNTIME: OnceLock<Runtime> = OnceLock::new();

/// Should be called once as soon as flutter starts
pub fn init_runtime() {
    RUNTIME.get_or_init(|| {
        tokio::runtime::Builder::new_current_thread()
            .enable_all()
            .build()
            .expect("Failed to create Tokio runtime")
    });
}

// Access to the runtime
pub fn get_runtime() -> &'static Runtime {
    RUNTIME
        .get()
        .expect("Tokio runtime must be initialized first by calling init_bridge()")
}
