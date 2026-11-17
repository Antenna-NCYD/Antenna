use std::sync::Once;

static PANIC_LOGGING: Once = Once::new();

#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_backtrace();
    crate::utils::log_forwarder::forward_tracing_to_log();
    if rustls::crypto::aws_lc_rs::default_provider()
        .install_default()
        .is_err()
    {
        tracing::debug!("Rustls crypto provider already installed; keeping it");
    }

    PANIC_LOGGING.call_once(log_panics);
}

fn log_panics() {
    let default_hook = std::panic::take_hook();
    std::panic::set_hook(Box::new(move |info| {
        tracing::error!(%info, "panic");
        default_hook(info);
    }));
}

#[test]
fn test_pass() {
    assert_eq!(1 + 1, 2);
}
