use crate::core::antenna_behavior::AntennaBehaviourEvent;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    pub(crate) fn handle_behavior_event(&mut self, event: AntennaBehaviourEvent) {
        match event {
            AntennaBehaviourEvent::Mdns(e) => self.handle_mdns(e),
            AntennaBehaviourEvent::Identify(e) => self.handle_identify(e),
            AntennaBehaviourEvent::Signaling(e) => self.handle_signaling(e),
            AntennaBehaviourEvent::Gossipsub(e) => self.handle_gossipsub(e),
            AntennaBehaviourEvent::Kademlia(e) => self.handle_kademlia(e),
            AntennaBehaviourEvent::Dcutr(e) => self.handle_dcutr(e),
            AntennaBehaviourEvent::AutonatClient(e) => self.handle_autonat_client(e),
            _ => {}
        }
    }
}
