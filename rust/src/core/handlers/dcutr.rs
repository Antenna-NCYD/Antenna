use libp2p::dcutr;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    pub(super) fn handle_dcutr(&mut self, event: dcutr::Event) {
        match event.result {
            Ok(_) => {
                println!("Direct connection upgraded!!");
            },
            Err(e) =>
                println!("Hole punch failed: {}", e),
        }
    }
}