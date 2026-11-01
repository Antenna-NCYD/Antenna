use crate::core::tokio_runtime::init_runtime;

#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_backtrace();
    init_runtime();
}

#[test]
fn test_pass() {
    assert_eq!(1 + 1, 2);
}
