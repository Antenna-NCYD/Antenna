use crate::core::antenna_engine::AntennaEngine;
use libp2p::identify::Event;

impl AntennaEngine {
    pub(crate) fn handle_identify(&mut self, event: Event) {
        match event {
            Event::Received { .. } => {}
            Event::Sent { .. } => {}
            Event::Pushed { .. } => {}
            Event::Error { .. } => {}
        }
    }
}
