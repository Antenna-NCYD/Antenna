use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use libp2p::gossipsub::Event;

impl AntennaEngine {
    pub(crate) fn handle_gossipsub(&mut self, event: Event) {
        match event {
            Event::Message {
                propagation_source: _,
                message_id,
                message,
            } => {
                let Some(peer_id) = message.source else {
                    tracing::debug!(%message_id, "group chat message without source ignored");
                    return;
                };
                let Some((sent_at_byte, content_byte)) = message.data.split_first_chunk::<8>()
                else {
                    tracing::debug!(%message_id, peer = %peer_id, "group chat message is invalid, ignored");
                    return;
                };
                let sent_at = i64::from_be_bytes(*sent_at_byte);
                let Ok(content) = String::from_utf8(content_byte.to_vec()) else {
                    tracing::debug!(%message_id, peer = %peer_id, "group chat message is not valid UTF-8, ignored");
                    return;
                };
                let conversation_id = message.topic.to_string();
                tracing::debug!(
                    %conversation_id,
                    peer = %peer_id,
                    bytes = content.len(),
                    "group chat message received"
                );
                self.event_sink
                    .emit(AntennaDomainEvent::GroupMessageReceived {
                        message_id: message_id.to_string(),
                        conversation_id,
                        peer_id: peer_id.to_string(),
                        content,
                        sent_at,
                    });
            }
            Event::Subscribed { .. } => {}
            Event::Unsubscribed { .. } => {}
            Event::GossipsubNotSupported { .. } => {}
            Event::SlowPeer { .. } => {}
        }
    }
}
