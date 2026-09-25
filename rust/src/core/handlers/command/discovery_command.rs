use std::collections::HashMap;
use crate::api::antenna_domain_event::AntennaDomainEvent::AllDiscoveredPeers;
use crate::api::model::discovered_peer::DiscoveredPeerModel;
use crate::core::antenna_engine::AntennaEngine;

impl AntennaEngine {
    pub(super) fn handle_fetch_discovered_peers(&mut self) {
        let mut discovered_peers: HashMap<String, DiscoveredPeerModel> = HashMap::new();
        
        let _ = self.discovered_peers.iter().map(|(peer_id, dp)| {
            discovered_peers.insert(peer_id.to_string(), DiscoveredPeerModel::from(dp));
        });
        
        self.event_sink.emit(AllDiscoveredPeers {
            peers: discovered_peers,
        });
    }
}

