use crate::core::tokio_runtime::init_runtime;

#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_default_user_utils();
    init_runtime();
}
