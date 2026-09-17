use libp2p::identify::Event;
use crate::core::antenna_engine::AntennaEngine;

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