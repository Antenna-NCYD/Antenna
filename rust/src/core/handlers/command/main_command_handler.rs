use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_internal_command::AntennaInternalCommand;

impl AntennaEngine {
    /// Handles internal command event.
    pub(crate) fn handle_command_event(&mut self, cmd: AntennaInternalCommand) {
        match cmd {
            // Voicecalls
            AntennaInternalCommand::CallOffer { peer_id, multiaddr } =>
                self.handle_command_calloffer(&peer_id, multiaddr),
        }
    }


}
