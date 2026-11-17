use log::{LevelFilter, Log, Metadata, Record};
use rust_lib_antenna::utils::log_forwarder::LogForwarder;
use std::sync::Mutex;

const APP_TARGET: &str = "rust_lib_antenna::core::handlers::swarm";
const LIBRARY_TARGET: &str = "libp2p_swarm";

struct Capture {
    lines: Mutex<Vec<String>>,
}

static CAPTURE: Capture = Capture {
    lines: Mutex::new(Vec::new()),
};

impl Log for Capture {
    fn enabled(&self, _: &Metadata) -> bool {
        true
    }

    fn log(&self, record: &Record) {
        self.lines.lock().unwrap().push(format!(
            "{} {} {}",
            record.level(),
            record.target(),
            record.args()
        ));
    }

    fn flush(&self) {}
}

fn captured_while(emit: impl FnOnce()) -> Vec<String> {
    CAPTURE.lines.lock().unwrap().clear();
    tracing::subscriber::with_default(LogForwarder, emit);
    CAPTURE.lines.lock().unwrap().clone()
}

#[test]
fn only_useful_records_are_forwarded() {
    log::set_logger(&CAPTURE).unwrap();
    log::set_max_level(LevelFilter::Debug);

    let app_event = captured_while(|| {
        tracing::debug!(target: APP_TARGET, peer = %"alice", "peer connected");
    });
    assert_eq!(
        app_event,
        vec![format!("DEBUG {APP_TARGET} peer connected peer=alice")]
    );

    let library_debug = captured_while(|| {
        tracing::debug!(target: LIBRARY_TARGET, "protocol negotiated");
    });
    assert!(library_debug.is_empty());

    let library_warning = captured_while(|| {
        tracing::warn!(target: LIBRARY_TARGET, "connection reset");
    });
    assert_eq!(
        library_warning,
        vec![format!("WARN {LIBRARY_TARGET} connection reset")]
    );

    let span = captured_while(|| {
        let span = tracing::debug_span!(target: LIBRARY_TARGET, "Swarm::poll");
        span.in_scope(|| {});
    });
    assert!(span.is_empty());

    log::set_max_level(LevelFilter::Info);
    let above_max_level = captured_while(|| {
        tracing::debug!(target: APP_TARGET, "peer connected");
    });
    assert!(above_max_level.is_empty());
}
