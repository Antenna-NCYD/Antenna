use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use libp2p::{mdns::Event, Multiaddr, PeerId};
use std::collections::{HashMap, HashSet};

impl AntennaEngine {
    pub(crate) fn handle_mdns(&mut self, event: Event) {
        match event {
            Event::Discovered(list) => {
                for (peer_id, addresses) in Self::addresses_by_peer(list) {
                    if self.swarm.is_connected(&peer_id) {
                        continue;
                    }
                    tracing::trace!(peer = %peer_id, "peer discovered via mdns");

                    if !self.peers.is_antenna_peer(&peer_id) {
                        self.peers.add_discovery_candidate(peer_id);
                    }

                    self.dial_peer(peer_id, addresses);
                }
            }

            Event::Expired(list) => {
                for peer_id in Self::unique_peers(&list) {
                    if self.mdns_addr_count(&peer_id) == 0 && !self.swarm.is_connected(&peer_id) {
                        tracing::trace!(peer = %peer_id, "peer expired");

                        // TODO : may have to rethink peer expiration; it doesn't work and we should probably keep it but have an indication of the connection status. see `report_peer_status` function
                        // Indeed, for the peers which their connection status is unknown or disconnected,
                        // after a certain number of disconnected peers, we could prune them with some kind of
                        // cron job on flutter's side.
                        self.event_sink.emit(AntennaDomainEvent::PeerExpired {
                            peer_id: peer_id.to_string(),
                        });
                    }
                }
            }
        }
    }

    fn mdns_addr_count(&self, peer_id: &PeerId) -> usize {
        if let Some(mdns) = &self.swarm.behaviour().mdns.as_ref() {
            mdns.discovered_nodes().filter(|id| *id == peer_id).count()
        } else {
            0
        }
    }

    fn addresses_by_peer(list: Vec<(PeerId, Multiaddr)>) -> HashMap<PeerId, Vec<Multiaddr>> {
        let mut addresses_by_peer: HashMap<PeerId, Vec<Multiaddr>> = HashMap::new();
        for (peer_id, address) in list {
            addresses_by_peer.entry(peer_id).or_default().push(address);
        }
        addresses_by_peer
    }

    fn unique_peers(list: &[(PeerId, Multiaddr)]) -> HashSet<PeerId> {
        list.iter().map(|(id, _)| *id).collect()
    }
}
