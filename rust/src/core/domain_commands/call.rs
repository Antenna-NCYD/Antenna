use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_internal_command::AntennaInternalCommand;
use libp2p::Multiaddr;
use libp2p_identity::PeerId;

impl AntennaEngine {
    pub(super) fn start_call(&mut self, peer_id: &str, address: &str) {
        let (Ok(peer_id), Ok(multiaddr)) =
            (peer_id.parse::<PeerId>(), address.parse::<Multiaddr>())
        else {
            self.event_sink.emit(AntennaDomainEvent::Text(format!(
                "StartCall: invalid peer_id or address ({peer_id}, {address})"
            )));
            return;
        };

        self.handle_command_event(AntennaInternalCommand::CallOffer { peer_id, multiaddr });
    }

    pub(super) fn end_call(&mut self, _peer_id: &str) {}
}
