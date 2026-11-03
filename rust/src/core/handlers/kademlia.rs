use crate::core::antenna_engine::AntennaEngine;
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::utils::dht_utils::dht_key;
use libp2p::kad;
use libp2p::kad::Event;
use libp2p::swarm::dial_opts::{DialOpts, PeerCondition};
use libp2p::PeerId;

impl AntennaEngine {
    pub(crate) fn handle_kademlia(&mut self, event: kad::Event) {
        match event {
            Event::InboundRequest { .. } => {}
            Event::OutboundQueryProgressed { result, .. } => match &result {
                kad::QueryResult::StartProviding(r) => tracing::debug!("StartProviding: {:?}", r),
                kad::QueryResult::GetProviders(r) => match r {
                    Ok(kad::GetProvidersOk::FoundProviders { providers, .. }) => {
                        let local_peer_id = *self.swarm.local_peer_id();
                        for peer in providers.iter().filter(|p| **p != local_peer_id) {
                            self.handle_dht_provider(*peer);
                        }
                    }
                    Err(err) => {
                        tracing::error!("GetProviderErr: {}", err);
                    }
                    _ => {}
                },
                kad::QueryResult::Bootstrap(r) => tracing::debug!("Bootstrap: {:?}", r),
                _ => {}
            },
            Event::RoutingUpdated { .. } => {
                // Event received after successfully dialed to ipfs server.
                if !self.is_bootstrapped {
                    self.is_bootstrapped = true;
                    if let Some(kad) = self.swarm.behaviour_mut().kademlia.as_mut() {
                        let _ = kad.bootstrap();
                    }
                    self.discover_antenna_peers();
                    self.publish_providers();
                    // Addresses confirmed before the bootstrap still have to be announced.
                    self.providers_dirty = true;
                }
            }
            Event::UnroutablePeer { .. } => {}
            Event::RoutablePeer { .. } => {}
            Event::PendingRoutablePeer { .. } => {}
            Event::ModeChanged { .. } => {}
        }
    }

    fn handle_dht_provider(&mut self, peer: PeerId) {
        if AntennaPeers::is_antenna_peer(&peer) {
            self.request_peer_info_after_discovery(&peer);
            return;
        }

        if !AntennaPeers::add_dht_candidate(peer) {
            // Already dialing / waiting for the identify of this peer.
            return;
        }

        if self.swarm.is_connected(&peer) {
            // Identify will (or already did) classify it.
            return;
        }

        tracing::debug!("Dialing DHT provider peer={}", peer);
        let opts = DialOpts::peer_id(peer)
            .condition(PeerCondition::DisconnectedAndNotDialing)
            .build();
        if let Err(err) = self.swarm.dial(opts) {
            tracing::debug!("Failed to dial DHT provider peer={}: {}", peer, err);
            AntennaPeers::remove_dht_candidate(&peer);
        }
    }

    /// Looks for the peers that announced themselves under `all/antenna`.
    /// Although, idk why, but there are peers that aren't antenna that
    /// announced themselves there as well... // TODO : investigate why, I suspect bots since the internet is dead and all.
    /// TODO : Function should be elsewhere?
    pub(crate) fn discover_antenna_peers(&mut self) {
        if !self.is_bootstrapped {
            return;
        }
        if let Some(kad) = self.swarm.behaviour_mut().kademlia.as_mut() {
            kad.get_providers(dht_key("all", "antenna"));
        }
    }

    /// Publishes providers to the DHT.
    /// We send some of the peer's information, so it's possible for others to fetch it.
    pub(crate) fn publish_providers(&mut self) {
        if !self.is_bootstrapped {
            return;
        }

        let local_peer_id = self.swarm.local_peer_id().to_string();
        if let Some(kad) = self.swarm.behaviour_mut().kademlia.as_mut() {
            let keys = [dht_key("peer", &local_peer_id), dht_key("all", "antenna")];

            for key in keys {
                if let Err(err) = kad.start_providing(key) {
                    tracing::error!("Failed to publish provider: {}", err);
                }
            }
        }
    }
}
