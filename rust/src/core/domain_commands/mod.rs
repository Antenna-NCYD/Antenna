mod call;
mod identity;

use crate::api::antenna_domain_command::AntennaDomainCommand;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    pub(crate) fn handle_domain_command(&mut self, cmd: AntennaDomainCommand) {
        match cmd {
            AntennaDomainCommand::StartCall { peer_id, address } => {
                self.start_call(&peer_id, &address)
            }
            AntennaDomainCommand::EndCall { peer_id } => self.end_call(&peer_id),
            AntennaDomainCommand::PublishIdentity => self.publish_identity(),
        }
    }
}
