use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    /// Handles internal command event.
    pub(crate) fn handle_command_event(&mut self, cmd: AntennaDomainCommand) {
        match cmd {
            // Meeting
            AntennaDomainCommand::StartCall { peer_id } => {
                self.handle_command_send_call_offer(&peer_id)
            }
            AntennaDomainCommand::AcceptCall { peer_id } => {
                self.handle_command_accept_call(&peer_id)
            }
            AntennaDomainCommand::RefuseCall { peer_id } => {
                self.handle_command_refuse_call(&peer_id)
            }
            AntennaDomainCommand::CancelCall { peer_id } => {
                self.handle_command_cancel_call(&peer_id)
            }
            AntennaDomainCommand::EndCall { peer_id } => self.handle_command_end_call(&peer_id),

            // identity
            AntennaDomainCommand::PublishIdentity => self.publish_identity(),

            // Discovery
            AntennaDomainCommand::FetchDiscoveredPeers => self.handle_fetch_discovered_peers(),
            AntennaDomainCommand::SyncProfile { info } => self.profile.update(info),
        }
    }
}
