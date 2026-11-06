use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::frb_generated::StreamSink;

#[flutter_rust_bridge::frb(ignore)]
pub trait CallEventSink: Send + Sync + 'static {
    fn emit(&self, event: AntennaDomainEvent);
}

impl CallEventSink for StreamSink<AntennaDomainEvent> {
    fn emit(&self, event: AntennaDomainEvent) {
        if let Err(error) = self.add(event) {
            tracing::debug!(?error, "event not delivered, Flutter stream closed");
        }
    }
}
