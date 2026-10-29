use libp2p::kad;
use libp2p::kad::Event;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    pub(crate) fn handle_kademlia(&mut self, event: kad::Event) {
        match event {
            Event::InboundRequest { .. } => {}
            Event::OutboundQueryProgressed { .. } => {}
            Event::RoutingUpdated { .. } => {
                // Event received after successfully dialed to ipfs server.
                if !self.is_bootstrapped {
                    self.is_bootstrapped = true;
                    let _ = self.swarm.behaviour_mut().kademlia.bootstrap();
                }
            }
            Event::UnroutablePeer { .. } => {}
            Event::RoutablePeer { .. } => {}
            Event::PendingRoutablePeer { .. } => {}
            Event::ModeChanged { .. } => {}
        }
    }
}