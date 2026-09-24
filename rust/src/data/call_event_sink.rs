use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::frb_generated::StreamSink;

#[flutter_rust_bridge::frb(ignore)]
pub trait CallEventSink: Send + Sync + 'static {
    fn emit(&self, event: AntennaDomainEvent);
}

impl CallEventSink for StreamSink<AntennaDomainEvent> {
    fn emit(&self, event: AntennaDomainEvent) {
        self.add(event).unwrap();
    }
}

// impl CallEventSink for StreamSink<String> {
//     fn emit(&self, event: AntennaDomainEvent) {
//         let str = serde_json::to_string(&event);
//         if let Ok(str) = str {
//             let _ = self.add(str).unwrap();
//         }
//     }
// }
