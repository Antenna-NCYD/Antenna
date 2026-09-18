use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_internal_command::AntennaInternalCommand;
use crate::data::antenna_request::AntennaSignalingRequest;
use libp2p::multiaddr::Protocol;
use libp2p::swarm::dial_opts;
use libp2p::Multiaddr;

impl AntennaEngine {
    /// Handles internal command event.
    pub(crate) fn handle_command_event(&mut self, cmd: AntennaInternalCommand) {
        match cmd {
            AntennaInternalCommand::CallOffer { peer_id, multiaddr } => {
                let addr_with_p2p = if multiaddr.iter().any(|p| matches!(p, Protocol::P2p(_))) {
                    multiaddr.clone()
                } else {
                    multiaddr.clone().with(Protocol::P2p(peer_id))
                };

                self.swarm.add_peer_address(peer_id, addr_with_p2p.clone());
                self.swarm.add_peer_address(peer_id, multiaddr.clone());

                let _ = self
                    .event_sink
                    .handle_event(AntennaDomainEvent::Text(format!(
                        "Dial vers peer: {}",
                        peer_id
                    )));

                // On invite une appel; on appel notre destinataire
                let req = AntennaSignalingRequest::CallInvite {
                    peer_id: self.swarm.local_peer_id().to_string(),
                };

                if self.swarm.is_connected(&peer_id) {
                    let _ = self
                        .swarm
                        .behaviour_mut()
                        .signaling
                        .send_request(&peer_id, req);
                } else {
                    self.pending_outbound_requests
                        .entry(peer_id)
                        .or_default()
                        .push(req);

                    let mut addresses = Vec::<Multiaddr>::new();
                    addresses.push(multiaddr);
                    let dial_opts = dial_opts::DialOpts::peer_id(peer_id)
                        .addresses(addresses)
                        .build();
                    let _ = self.swarm.dial(dial_opts);
                }
            }
        }
    }
}
