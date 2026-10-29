use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use libp2p::identify::Event;
use crate::utils::net_utils::is_wan;

impl AntennaEngine {
    pub(crate) fn handle_identify(&mut self, event: Event) {
        match event {
            Event::Received { peer_id, info, .. } => {
                // TODO : Figure out what to to with commented code
                // self.event_sink.emit(AntennaDomainEvent::PeerIdentified {
                //     peer_id: peer_id.to_string(),
                //     agent_version: info.agent_version,
                // });

                for addr in info.listen_addrs {
                    // TODO : Check if it's always a public IP or it there are cases that it's not
                    if is_wan(&addr) {
                        self.swarm.behaviour_mut().kademlia.add_address(&peer_id, addr);
                    }
                }
            }
            Event::Sent { .. } => {}
            Event::Pushed { .. } => {}
            Event::Error { .. } => {}
        }
    }
}
