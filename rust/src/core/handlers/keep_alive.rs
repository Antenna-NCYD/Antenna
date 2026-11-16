use crate::core::antenna_engine::AntennaEngine;
use crate::core::connection_keep_alive::KeepAliveEvent;

impl AntennaEngine {
    pub(super) fn handle_keep_alive(&mut self, event: KeepAliveEvent) {
        match event {
            KeepAliveEvent::CloseConnection { connection_id } => {
                let _ = self.swarm.close_connection(connection_id);
            }
        }
    }
}
