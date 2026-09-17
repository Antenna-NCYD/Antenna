use tokio::sync::mpsc;
use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::frb_generated::StreamSink;

#[flutter_rust_bridge::frb(ignore)]
pub trait CallEventSink: Send + Sync + 'static {
    fn handle_event(&self, event: AntennaDomainEvent);
}

// impl CallEventSink for mpsc::UnboundedSender<AntennaUiEvent> {
//     fn send_event(&self, event: AntennaUiEvent) {
//         let _ = self.send(event);
//     }
// }

impl CallEventSink for StreamSink<AntennaDomainEvent> {
    fn handle_event(&self, event: AntennaDomainEvent) {
        let _ = self.add(event).unwrap();
    }
}

// impl CallEventSink for StreamSink<String> {
//     fn handle_event(&self, event: AntennaDomainEvent) {
//         let str = serde_json::to_string(&event);
//         if let Ok(str) = str {
//             let _ = self.add(str).unwrap();
//         }
//     }
// }