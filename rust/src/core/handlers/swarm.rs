use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_behavior::AntennaBehaviourEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::discovered_peer::DiscoveredPeer;
use libp2p::multiaddr::Protocol;
use libp2p::Multiaddr;
use libp2p_identity::PeerId;

impl AntennaEngine {
    pub(crate) fn handle_connection_established(&mut self, peer_id: &PeerId) {
        self.event_sink.emit(AntennaDomainEvent::Text(format!(
            "ConnectionEstablished: {peer_id}"
        )));
        let requests = self.pending_outbound_requests.remove(peer_id);
        if requests.is_some() {
            for req in requests.unwrap() {
                let _ = self
                    .swarm
                    .behaviour_mut()
                    .signaling
                    .send_request(peer_id, req);
            }
        }
    }

    pub(crate) fn handle_incoming_connection(&mut self, send_back_addr: Multiaddr) {
        self.event_sink.emit(AntennaDomainEvent::Text(format!(
            "IncomingConnection: {send_back_addr}"
        )));
    }

    pub(crate) fn handle_behavior_event(&mut self, event: AntennaBehaviourEvent) {
        match event {
            AntennaBehaviourEvent::Mdns(e) => self.handle_mdns(e),
            AntennaBehaviourEvent::Identify(e) => self.handle_identify(e),
            AntennaBehaviourEvent::Signaling(e) => self.handle_signaling(e),
            _ => {}
        }
    }

    pub(crate) fn handle_new_external_addr_of_peer(
        &mut self,
        peer_id: &PeerId,
        address: Multiaddr,
    ) {
        // Sent to client, initial (minimal) information to flutter before asking
        // more info to peer
        self.event_sink.emit(AntennaDomainEvent::PeerDiscovered {
            peer_id: peer_id.to_string(),
            address: address.to_string(),
        });

        // Inserts discovered peer if missing. Otherwise pushes multiaddr
        self.discovered_peers
            .entry(*peer_id)
            .or_insert(DiscoveredPeer::new())
            .multiaddrs
            .insert(address.clone());

        // Ask peer for more information about itself
        if !self.discovered_peers.get(peer_id).unwrap().has_sent_request
            && !self.discovered_peers.get(peer_id).unwrap().has_info
        {
            let req = AntennaSignalingRequest::AskPeerInfo {
                from_multiaddrs: self
                    .our_dialable_multiaddrs
                    .iter()
                    .map(|a| a.to_string())
                    .collect(),
            };
            self.send_swarm_request(req, peer_id, &address);

            self.discovered_peers
                .get_mut(peer_id)
                .unwrap()
                .has_sent_request = true;
        }
    }

    pub(crate) fn handle_new_listen_addr(&mut self, address: Multiaddr) {
        // Indicates our interface that we listen locally.
        let mut full_multiaddr = address.clone();
        full_multiaddr.push(Protocol::P2p(*self.swarm.local_peer_id()));

        self.our_dialable_multiaddrs.push(full_multiaddr);
    }
}
