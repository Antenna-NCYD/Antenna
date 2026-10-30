use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::AntennaBehaviourEvent;
use crate::core::antenna_engine::AntennaEngine;
use libp2p::{Multiaddr, PeerId};

impl AntennaEngine {
    pub(crate) fn handle_connection_established(&mut self, peer_id: &PeerId) {
        // self.event_sink.emit(AntennaDomainEvent::Text(format!(
        //     "ConnectionEstablished: {peer_id}"
        // )));
    }

    pub(crate) fn handle_incoming_connection(&mut self, send_back_addr: Multiaddr) {
        // self.event_sink.emit(AntennaDomainEvent::Text(format!(
        //     "IncomingConnection: {send_back_addr}"
        // )));
    }

    pub(crate) fn handle_behavior_event(&mut self, event: AntennaBehaviourEvent) {
        match event {
            // TODO : maybe rename variable to `is_local_discovery_ignored`
            // It would be more explicit, because mdns is still doing its job.
            // TODO : Add comment to structure's variable, explaining that there's no way to actually disable mdns without rebuilding the swarm. Which is why we use the variable.
            AntennaBehaviourEvent::Mdns(e) => {
                if self.is_local_discovery_enabled() {
                    self.handle_mdns(e)
                }
            },
            AntennaBehaviourEvent::Identify(e) => self.handle_identify(e),
            AntennaBehaviourEvent::Signaling(e) => self.handle_signaling(e),
            AntennaBehaviourEvent::Gossipsub(e) => self.handle_gossipsub(e),
            AntennaBehaviourEvent::Kademlia(e) => self.handle_kademlia(e),
            AntennaBehaviourEvent::Dcutr(e) => self.handle_dcutr(e),
            _ => {}
        }
    }
}
