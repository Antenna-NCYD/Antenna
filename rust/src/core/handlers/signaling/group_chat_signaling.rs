use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use libp2p::gossipsub;

impl AntennaEngine {
    pub(super) fn handle_group_chat_invited(&mut self, chat_id: String, name: String) {
        if let Ok(sub_confirm) = self
            .swarm
            .behaviour_mut()
            .gossipsub
            .subscribe(&gossipsub::IdentTopic::new(&chat_id))
        {
            if sub_confirm {
                self.event_sink
                    .emit(AntennaDomainEvent::GroupChatJoined { chat_id, name })
            }
        }
    }
}
