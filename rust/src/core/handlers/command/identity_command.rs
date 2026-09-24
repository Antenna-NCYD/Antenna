use crate::core::antenna_engine::AntennaEngine;
use libp2p_identity::PeerId;

impl AntennaEngine {
    pub(super) fn publish_identity(&mut self) {
        let peers: Vec<PeerId> = self.swarm.connected_peers().cloned().collect();
        self.swarm.behaviour_mut().identify.push(peers);
    }
}
