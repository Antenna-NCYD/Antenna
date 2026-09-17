use libp2p::Multiaddr;
use libp2p_identity::PeerId;

#[flutter_rust_bridge::frb(ignore)]
pub enum AntennaInternalCommand {
    Dial {
        peer_id: PeerId,
        multiaddr: Multiaddr,
    }
}