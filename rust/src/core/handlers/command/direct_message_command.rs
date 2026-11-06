use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use anyhow::Context;
use libp2p::PeerId;

impl AntennaEngine {
    pub(super) fn handle_command_send_direct_message(
        &mut self,
        target_peer_id: &str,
        message_id: String,
        content: String,
    ) -> anyhow::Result<()> {
        let peer_id: PeerId = target_peer_id.parse().context("invalid peer id")?;

        tracing::debug!(peer = %peer_id, %message_id, "direct message sent");
        let request = AntennaSignalingRequest::DirectMessage {
            message_id: message_id.clone(),
            content,
        };

        let _request_id = self
            .swarm
            .behaviour_mut()
            .signaling
            .send_request(&peer_id, request);

        self.pending_direct_messages
            .insert(_request_id, (peer_id, message_id.clone()));

        tracing::debug!(peer = %peer_id, %message_id, "direct message request queued");
        Ok(())
    }
}
