use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    /// Handles internal command event.
    pub(crate) fn handle_command_event(&mut self, cmd: AntennaDomainCommand) {
        match cmd {
            // Meeting
            AntennaDomainCommand::StartCall { peer_id, sdp } => {
                self.handle_command_send_call_offer(&peer_id, sdp)
            }
            AntennaDomainCommand::AcceptCall { peer_id, sdp } => {
                self.handle_command_accept_call(&peer_id, sdp)
            }
            AntennaDomainCommand::RefuseCall { peer_id } => {
                self.handle_command_refuse_call(&peer_id)
            }
            AntennaDomainCommand::CancelCall { peer_id } => {
                self.handle_command_cancel_call(&peer_id)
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
            AntennaDomainCommand::PublishIdentity => self.publish_identity(),

            // Discovery
            AntennaDomainCommand::SyncProfile { info } => self.profile.update(info),

            // Group Chat
            AntennaDomainCommand::CreateGroupChat { chat_id, peer_ids } => {
                (self).handle_command_create_group_chat(chat_id, peer_ids)
            }
            AntennaDomainCommand::InviteToGroupChat { chat_id, peer_ids } => {
                (self).handle_command_group_chat_invite(chat_id, peer_ids)
            }
            AntennaDomainCommand::SendGroupChatMessage { chat_id, content } => {
                (self).handle_send_group_chat_message(chat_id, content)
            }
        }
    }
}
