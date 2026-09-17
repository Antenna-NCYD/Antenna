use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::{json, ProtocolSupport};
use libp2p::swarm::NetworkBehaviour;
use libp2p::{
    dcutr, identify, mdns, noise, ping, relay, request_response, tcp, yamux, PeerId,
    StreamProtocol, Swarm, SwarmBuilder,
};
use std::time::Duration;

// TODO : à le déplacer
pub const ANTENNA_PROTOCOL: &str = "/antenna/1.0.0";

#[flutter_rust_bridge::frb(ignore)]
#[derive(NetworkBehaviour)]
pub struct AntennaBehaviour {
    pub ping: ping::Behaviour,
    pub identify: identify::Behaviour,
    pub relay: relay::client::Behaviour,
    pub dcutr: dcutr::Behaviour,
    pub mdns: mdns::tokio::Behaviour,
    pub signaling: json::Behaviour<AntennaSignalingRequest, AntennaSignalingResponse>,
}

impl AntennaBehaviour {
    pub fn new(
        key_pair: &libp2p::identity::Keypair,
        local_peer_id: &PeerId,
        relay_client: relay::client::Behaviour,
    ) -> Self {
        let identify_config =
            identify::Config::new(ANTENNA_PROTOCOL.to_string(), key_pair.public());
        let mdns = mdns::tokio::Behaviour::new(mdns::Config::default(), *local_peer_id).unwrap();

        AntennaBehaviour {
            ping: ping::Behaviour::default(),
            identify: identify::Behaviour::new(identify_config),
            relay: relay_client,
            dcutr: dcutr::Behaviour::new(*local_peer_id),
            mdns,
            signaling: json::Behaviour::<AntennaSignalingRequest, AntennaSignalingResponse>::new(
                [(StreamProtocol::new(ANTENNA_PROTOCOL), ProtocolSupport::Full)],
                request_response::Config::default(),
            ),
        }
    }
}
