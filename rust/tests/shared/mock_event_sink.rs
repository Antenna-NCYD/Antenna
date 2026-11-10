use rust_lib_antenna::api::antenna_domain_event::AntennaDomainEvent;
use rust_lib_antenna::data::call_event_sink::CallEventSink;
use std::sync::Mutex;

#[derive(Debug)]
pub struct MockEventSink {
    pub events: Mutex<Vec<AntennaDomainEvent>>,
}

impl MockEventSink {
    pub(crate) fn new() -> Self {
        Self {
            events: Mutex::new(Vec::new()),
        }
    }
}

impl CallEventSink for MockEventSink {
    fn emit(&self, event: AntennaDomainEvent) {
        self.events.lock().unwrap().push(event);
    }
}
