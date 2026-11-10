use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use anyhow::Context;
use libp2p::gossipsub;
use libp2p::PeerId;
use std::collections::HashSet;

impl AntennaEngine {
    pub(super) fn handle_command_create_group_chat(
        &mut self,
        chat_id: String,
        peer_ids: HashSet<String>,
        chat_name: String,
    ) -> anyhow::Result<()> {
        let topic = gossipsub::IdentTopic::new(&chat_id);
        self.swarm
            .behaviour_mut()
            .gossipsub
            .subscribe(&topic)
            .context("joining group chat")?;
        tracing::debug!(%chat_id, peers = peer_ids.len(), "group chat created");
        self.handle_command_group_chat_invite(chat_id, peer_ids, chat_name)
    }

    pub(super) fn handle_command_group_chat_invite(
        &mut self,
        conversation_id: String,
        peer_ids: HashSet<String>,
        name: String,
    ) -> anyhow::Result<()> {
        for string_peer_id in peer_ids {
            let peer_id: PeerId = string_peer_id.parse().context("invalid peer id")?;
            let _ = self.swarm.behaviour_mut().signaling.send_request(
                &peer_id,
                AntennaSignalingRequest::GroupInvite {
                    conversation_id: conversation_id.clone(),
                    name: name.clone(),
                },
            );
        }
        Ok(())
    }

    pub(super) fn handle_command_quit_group_chat(&mut self, chat_id: String) -> anyhow::Result<()> {
        let was_subscribed = self
            .swarm
            .behaviour_mut()
            .gossipsub
            .unsubscribe(&gossipsub::IdentTopic::new(&chat_id));
        anyhow::ensure!(was_subscribed, "not subscribed to group chat {chat_id}");
        tracing::info!(%chat_id, "group chat left");
        Ok(())
    }

    pub(super) fn handle_command_sub_to_topic(&mut self, chat_id: String) -> anyhow::Result<()> {
        let newly_joined = self
            .swarm
            .behaviour_mut()
            .gossipsub
            .subscribe(&gossipsub::IdentTopic::new(&chat_id))
            .context("subscribing to group chat")?;
        if newly_joined {
            tracing::info!(%chat_id, "group chat joined");
        }
        Ok(())
    }

    pub(super) fn handle_send_group_message(
        &mut self,
        chat_id: String,
        content: String,
        sent_at: i64,
    ) -> anyhow::Result<()> {
        let mut payload = Vec::with_capacity(content.len() + 8);
        payload.extend_from_slice(&sent_at.to_be_bytes());
        payload.extend_from_slice(content.as_bytes());
        let topic = gossipsub::IdentTopic::new(&chat_id);
        self.swarm
            .behaviour_mut()
            .gossipsub
            .publish(topic, payload)
            .context("publishing group chat message")?;

        tracing::debug!(%chat_id, bytes = content.len(), "group chat message sent");
        Ok(())
    }
}
