use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::utils::dht_utils::dht_key;
use libp2p::kad::Event;
use libp2p::{kad};
use tracing::log;

impl AntennaEngine {
    pub(crate) fn handle_kademlia(&mut self, event: kad::Event) {
        match event {
            Event::InboundRequest { .. } => {}
            Event::OutboundQueryProgressed { result, .. } => {
                match &result {
                    kad::QueryResult::StartProviding(r) => log::debug!("StartProviding: {:?}", r),
                    kad::QueryResult::GetProviders(r) => {
                        log::debug!("GetProviders: {:?}", r); // TODO : To remove
                        match r {
                            Ok(kad::GetProvidersOk::FoundProviders { providers, .. }) => {
                                log::debug!("FoundProviders: {:?}", providers); // TODO : To remove
                                let local_peer_id = *self.swarm.local_peer_id();
                                for peer in providers.iter().filter(|p| {
                                    **p != local_peer_id
                                        && AntennaPeers::is_antenna_peer(p)
                                        && !AntennaPeers::has_sent_ask_peer_info(p)
                                }) {
                                    let _bla = peer.to_string();

                                    println!("Asking for peer info : ${}", peer);

                                    self.event_sink.emit(AntennaDomainEvent::PeerDiscovered {
                                        peer_id: peer.to_string(),
                                    });
                                    let _ = self
                                        .swarm
                                        .behaviour_mut()
                                        .signaling
                                        .send_request(peer, AntennaSignalingRequest::AskPeerInfo);

                                    AntennaPeers::set_sent_ask_peer_info(peer).unwrap_or_else(
                                        |err| {
                                            log::error!(
                                                "Failed to update exposed peer info: {}",
                                                err
                                            );
                                        },
                                    );
                                }
                            }
                            Err(err) => {
                                log::error!("GetProviderErr: {}", err);
                            }
                            _ => {}
                        }
                    }
                    kad::QueryResult::Bootstrap(r) => log::debug!("Bootstrap: {:?}", r),
                    _ => {}
                }
            }
            Event::RoutingUpdated { .. } => {
                // Event received after successfully dialed to ipfs server.
                if !self.is_bootstrapped {
                    self.is_bootstrapped = true;
                    let _ = self.swarm.behaviour_mut().kademlia.bootstrap();
                    self.publish_providers();
                    self.discover_antenna_peers();
                    // TODO : break?
                }
            }
            Event::UnroutablePeer { .. } => {}
            Event::RoutablePeer { .. } => {}
            Event::PendingRoutablePeer { .. } => {}
            Event::ModeChanged { .. } => {}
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
        self.swarm
            .behaviour_mut()
            .kademlia
            .get_providers(dht_key("all", "antenna"));
    }

    /// Publishes providers to the DHT.
    /// We send some of the peer's information, so it's possible for others to fetch it.
    pub(crate) fn publish_providers(&mut self) {
        if !self.is_bootstrapped {
            return;
        }

        let local_peer_id = self.swarm.local_peer_id().to_string();
        let kad = &mut self.swarm.behaviour_mut().kademlia;

        let keys = [dht_key("peer", &local_peer_id), dht_key("all", "antenna")];

        for key in keys {
            if let Err(err) = kad.start_providing(key) {
                log::error!("Failed to publish provider: {}", err);
            }
        }
    }
}
