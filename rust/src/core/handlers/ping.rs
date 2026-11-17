use crate::core::antenna_engine::AntennaEngine;
use libp2p::ping::{Event, Failure};

impl AntennaEngine {
    pub(super) fn handle_ping(&mut self, event: Event) {
        match event.result {
            Ok(round_trip) => {
                tracing::trace!(peer = %event.peer, ?round_trip, "ping answered");
            }
            Err(Failure::Unsupported) => {
                tracing::debug!(peer = %event.peer, "peer does not answer pings");
            }
            Err(error) => {
                tracing::debug!(
                    peer = %event.peer,
                    id = %event.connection,
                    %error,
                    "ping failed, closing connection"
                );
                let _ = self.swarm.close_connection(event.connection);
            }
        }
    }
}
