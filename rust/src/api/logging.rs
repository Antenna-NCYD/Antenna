flutter_rust_bridge::enable_frb_rust_to_dart_logging!(setup_dart_logging_output = false);

pub enum RustLogLevel {
    Error,
    Warn,
    Info,
    Debug,
    Trace,
}

#[flutter_rust_bridge::frb(sync)]
pub fn set_rust_log_level(level: RustLogLevel) {
    log::set_max_level(match level {
        RustLogLevel::Error => log::LevelFilter::Error,
        RustLogLevel::Warn => log::LevelFilter::Warn,
        RustLogLevel::Info => log::LevelFilter::Info,
        RustLogLevel::Debug => log::LevelFilter::Debug,
        RustLogLevel::Trace => log::LevelFilter::Trace,
    });
}
