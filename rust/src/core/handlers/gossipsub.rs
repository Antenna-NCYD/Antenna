use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use libp2p::gossipsub::Event;
use std::str;

impl AntennaEngine {
    pub(crate) fn handle_gossipsub(&mut self, event: Event) {
        match event {
            Event::Message {
                propagation_source: _,
                message_id,
                message,
            } => {
                let content = str::from_utf8(&message.data).unwrap().to_string();
                let peer_id = message.source.unwrap();
                let chat_id = message.topic.to_string();
                tracing::debug!(
                    %chat_id,
                    peer = %peer_id,
                    bytes = content.len(),
                    "group chat message received"
                );
                self.event_sink
                    .emit(AntennaDomainEvent::GroupChatMessageReceived {
                        message_id: message_id.to_string(),
                        chat_id,
                        peer_id: peer_id.to_string(),
                        content,
                    });
            }
            Event::Subscribed { .. } => {}
            Event::Unsubscribed { .. } => {}
            Event::GossipsubNotSupported { .. } => {}
            Event::SlowPeer { .. } => {}
        }
    }
}
