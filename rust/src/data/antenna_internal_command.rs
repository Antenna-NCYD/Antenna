use libp2p::Multiaddr;
use libp2p_identity::PeerId;

/// Represents internal commands for the Antenna service.
/// Use the enum to send a command of type mpsc::UnboundedSender<AntennaInternalCommand>
///
/// For example: cmd_tx.send(AntennaInternalCommand::Dial { .. })
#[flutter_rust_bridge::frb(ignore)]
pub enum AntennaInternalCommand {
    CallOffer {
        peer_id: PeerId,
        multiaddr: Multiaddr,
    },
}
