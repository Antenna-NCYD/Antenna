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
            AntennaDomainCommand::CreateGroupChat {
                chat_id,
                peer_ids,
                chat_name,
            } => (self).handle_command_create_group_chat(chat_id, peer_ids, chat_name),
            AntennaDomainCommand::InviteToGroupChat {
                chat_id,
                peer_ids,
                chat_name,
            } => (self).handle_command_group_chat_invite(chat_id, peer_ids, chat_name),
            AntennaDomainCommand::SubToTopic { chat_id } => {
                (self).handle_command_sub_to_topic(chat_id)
            }
            AntennaDomainCommand::SendGroupChatMessage { chat_id, content } => {
                (self).handle_send_group_chat_message(chat_id, content)
            }
            AntennaDomainCommand::SendDirectMessage {
                peer_id,
                message_id,
                content,
            } => (self).handle_command_send_direct_message(&peer_id, message_id, content),
            AntennaDomainCommand::QuitGroupChat { chat_id } => {
                (self).handle_command_quit_group_chat(chat_id)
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
