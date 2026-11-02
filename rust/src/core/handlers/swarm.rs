use crate::core::antenna_behavior::AntennaBehaviourEvent;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    pub(crate) fn handle_behavior_event(&mut self, event: AntennaBehaviourEvent) {
        match event {
            // TODO : maybe rename variable to `is_local_discovery_ignored`
            // It would be more explicit, because mdns is still doing its job.
            // TODO : Add comment to structure's variable, explaining that there's no way to actually disable mdns without rebuilding the swarm. Which is why we use the variable.
            AntennaBehaviourEvent::Mdns(e) => {
                if self.is_local_discovery_enabled() {
                    self.handle_mdns(e)
                }
            }
            AntennaBehaviourEvent::Identify(e) => self.handle_identify(e),
            AntennaBehaviourEvent::Signaling(e) => self.handle_signaling(e),
            AntennaBehaviourEvent::Gossipsub(e) => self.handle_gossipsub(e),
            AntennaBehaviourEvent::Kademlia(e) => self.handle_kademlia(e),
            AntennaBehaviourEvent::Dcutr(e) => self.handle_dcutr(e),
            _ => {}
        }
    }
}
