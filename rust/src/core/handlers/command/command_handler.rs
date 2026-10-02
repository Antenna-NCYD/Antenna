use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    /// Handles internal command event.
    pub(crate) fn handle_command_event(&mut self, cmd: AntennaDomainCommand) {
        match cmd {
            // Voicecalls
            AntennaDomainCommand::StartCall { peer_id, address } => {
                self.handle_command_calloffer(&peer_id, &address)
            }
            AntennaDomainCommand::EndCall { peer_id } => self.end_call(&peer_id),
            AntennaDomainCommand::PublishIdentity => self.publish_identity(),
            AntennaDomainCommand::FetchDiscoveredPeers => self.handle_fetch_discovered_peers(),
            AntennaDomainCommand::SyncProfile { info } => self.profile.update(info),
        }
    }
}
