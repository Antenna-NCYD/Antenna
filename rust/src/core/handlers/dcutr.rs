use crate::core::antenna_engine::AntennaEngine;
use libp2p::dcutr;

impl AntennaEngine {
    pub(super) fn handle_dcutr(&mut self, event: dcutr::Event) {
        match event.result {
            Ok(_) => {
                tracing::debug!("Direct connection upgraded!!");
            }
            Err(error) => tracing::debug!(%error, "hole punch failed"),
        }
    }
}
