use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use libp2p::gossipsub;
use libp2p::PeerId;
use std::collections::HashSet;

impl AntennaEngine {
    pub(super) fn handle_command_create_group_chat(
        &mut self,
        chat_id: String,
        peer_ids: HashSet<String>,
        chat_name: String,
    ) {
        let topic = gossipsub::IdentTopic::new(&chat_id);
        match self.swarm.behaviour_mut().gossipsub.subscribe(&topic) {
            Ok(_) => tracing::debug!(%chat_id, peers = peer_ids.len(), "group chat created"),
            Err(error) => tracing::warn!(%chat_id, %error, "group chat subscription failed"),
        }

        self.handle_command_group_chat_invite(chat_id, peer_ids, chat_name);
    }

    pub(super) fn handle_command_group_chat_invite(
        &mut self,
        chat_id: String,
        peer_ids: HashSet<String>,
        chat_name: String,
    ) {
        for string_peer_id in peer_ids {
            let Ok(peer_id) = string_peer_id.parse::<PeerId>() else {
                tracing::warn!(
                    %chat_id,
                    peer_id = %string_peer_id,
                    "group chat invite: invalid peer id"
                );
                continue;
            };
            let _ = self.swarm.behaviour_mut().signaling.send_request(
                &peer_id,
                AntennaSignalingRequest::GroupChatInvite {
                    chat_id: chat_id.clone(),
                    chat_name: chat_name.clone(),
                },
            );
        }
    }

    pub(super) fn handle_command_quit_group_chat(
        &mut self,
        chat_id: String,
    ) {
        match self
            .swarm
            .behaviour_mut()
            .gossipsub
            .unsubscribe(&gossipsub::IdentTopic::new(&chat_id))
        {
            true => {
                tracing::debug!(%chat_id, "group chat left");
            }
            false => {tracing::warn!(%chat_id, "group chat unsubscription failed")}
        }
    }

    pub(super) fn handle_command_sub_to_topic(
        &mut self,
        chat_id: String,
    ) {
        match self
            .swarm
            .behaviour_mut()
            .gossipsub
            .subscribe(&gossipsub::IdentTopic::new(&chat_id))
        {
            Ok(true) => {
                tracing::debug!(%chat_id, "group chat joined");
            }
            Ok(false) => {}
            Err(error) => tracing::warn!(%chat_id, %error, "group chat subscription failed"),
        }
    }

    pub(super) fn handle_send_group_chat_message(&mut self, chat_id: String, content: String) {
        let topic = gossipsub::IdentTopic::new(&chat_id);

        match self
            .swarm
            .behaviour_mut()
            .gossipsub
            .publish(topic.clone(), content.as_bytes())
        {
            Ok(message_id) => {
                tracing::debug!(%chat_id, bytes = content.len(), "group chat message sent");
                self.event_sink
                    .emit(AntennaDomainEvent::GroupChatMessageSent {
                        message_id: message_id.to_string(),
                    })
            }
            Err(error) => tracing::warn!(%chat_id, %error, "group chat publish failed"),
        }
    }
}
