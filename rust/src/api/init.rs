use crate::core::tokio_runtime::init_runtime;

#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_backtrace();
    if rustls::crypto::aws_lc_rs::default_provider()
        .install_default()
        .is_err()
    {
        tracing::debug!("Rustls crypto provider already installed; keeping it");
    }

    init_runtime();
}

#[test]
fn test_pass() {
    assert_eq!(1 + 1, 2);
}
