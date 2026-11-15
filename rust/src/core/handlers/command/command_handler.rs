use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    /// Handles internal command event.
    pub(crate) fn handle_command_event(&mut self, cmd: AntennaDomainCommand) -> anyhow::Result<()> {
        match cmd {
            // Meeting
            AntennaDomainCommand::StartCall { peer_id, sdp } => {
                self.handle_command_send_call_offer(&peer_id, sdp)
            }
            AntennaDomainCommand::AcceptCall { peer_id, sdp } => {
                self.handle_command_accept_call(&peer_id, sdp)
            }
            AntennaDomainCommand::EndCall { peer_id } => self.handle_command_end_call(&peer_id),
            AntennaDomainCommand::SendIceCandidate {
                peer_id,
                candidate,
                sdp_m_line_index,
                sdp_m_id,
            } => self.handle_command_send_ice_candidate(
                &peer_id,
                candidate,
                sdp_m_line_index,
                sdp_m_id,
            ),

            // identity
            AntennaDomainCommand::PublishIdentity => {
                self.publish_identity();
                Ok(())
            }

            // Discovery
            AntennaDomainCommand::SyncProfile { profile } => {
                self.profile.update(profile);
                Ok(())
            }
            AntennaDomainCommand::ToggleLocalDiscovery { toggle } => {
                self.toggle_local_discovery(toggle);
                Ok(())
            }
            AntennaDomainCommand::ToggleExternalDiscovery { toggle } => {
                self.toggle_external_discovery(toggle);
                Ok(())
            }

            // Group Chat
            AntennaDomainCommand::CreateGroup {
                conversation_id,
                peer_ids,
                name,
            } => (self).handle_command_create_group_chat(conversation_id, peer_ids, name),
            AntennaDomainCommand::InviteToGroup {
                conversation_id,
                peer_ids,
                name,
            } => (self).handle_command_group_chat_invite(conversation_id, peer_ids, name),
            AntennaDomainCommand::SubToTopic { conversation_id } => {
                (self).handle_command_sub_to_topic(conversation_id)
            }
            AntennaDomainCommand::SendGroupMessage {
                conversation_id,
                content,
                sent_at,
            } => (self).handle_send_group_message(conversation_id, content, sent_at),
            AntennaDomainCommand::SendPrivateMessage {
                peer_id,
                conversation_id,
                message_id,
                content,
                sent_at,
            } => (self).handle_command_send_private_message(
                &peer_id,
                message_id,
                content,
                conversation_id,
                sent_at,
            ),
            AntennaDomainCommand::QuitGroup { conversation_id } => {
                (self).handle_command_quit_group_chat(conversation_id)
            }

            // General
            AntennaDomainCommand::ToggleListenners { toggle } => {
                if toggle {
                    self.listen_default()
                } else {
                    self.stop_listening()
                }
            }
            AntennaDomainCommand::CloseAllConnections => self.close_all_connections(),
        }
    }
}
