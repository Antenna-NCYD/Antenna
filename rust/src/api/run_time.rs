use std::sync::OnceLock;
use tokio::runtime::Runtime;

// 1. Create a globally accessible, thread-safe slot for the runtime
static RUNTIME: OnceLock<Runtime> = OnceLock::new();

/// 2. Call this function exactly once from Flutter when the app boots up.
pub fn init_bridge() {
    RUNTIME.get_or_init(|| {
        tokio::runtime::Builder::new_current_thread()
            .enable_all()
            .build()
            .expect("Failed to create Tokio runtime")
    });
}

/// 3. Helper function to access the runtime throughout your Rust code
pub(crate) fn get_runtime() -> &'static Runtime {
    RUNTIME.get().expect("Tokio runtime must be initialized first by calling init_bridge()")
}