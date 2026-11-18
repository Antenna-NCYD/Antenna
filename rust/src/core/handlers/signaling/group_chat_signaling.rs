use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::gossipsub;
use libp2p::request_response::ResponseChannel;

impl AntennaEngine {
    pub(super) fn handle_group_chat_invited(
        &mut self,
        chat_id: String,
        name: String,
        channel: ResponseChannel<AntennaSignalingResponse>,
    ) {
        match self
            .swarm
            .behaviour_mut()
            .gossipsub
            .subscribe(&gossipsub::IdentTopic::new(&chat_id))
        {
            Ok(true) => {
                tracing::debug!(%chat_id, "group chat joined");
                self.event_sink.emit(AntennaDomainEvent::GroupJoined {
                    conversation_id: chat_id,
                    name,
                })
            }
            Ok(false) => {}
            Err(error) => {
                tracing::warn!(%chat_id, %error, "group chat subscription failed");
                return;
            }
        }
        if self
            .swarm
            .behaviour_mut()
            .signaling
            .send_response(channel, AntennaSignalingResponse::GroupInviteReceived)
            .is_err()
        {
            tracing::debug!("group chat invite acknowledgement not sent");
        }
    }
}
