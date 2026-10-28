use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::{json, ProtocolSupport};
use libp2p::swarm::NetworkBehaviour;
use libp2p::{
    dcutr, kad, gossipsub, identify, mdns, ping, relay, request_response, PeerId, StreamProtocol,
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
    pub kademlia: kad::Behaviour<kad::store::MemoryStore>,
    pub mdns: mdns::tokio::Behaviour,
    pub signaling: json::Behaviour<AntennaSignalingRequest, AntennaSignalingResponse>,
    pub gossipsub: gossipsub::Behaviour,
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

        let gossipsub = gossipsub::Behaviour::new(
            gossipsub::MessageAuthenticity::Signed(key_pair.clone()),
            gossipsub::ConfigBuilder::default().build().unwrap(),
        )
        .unwrap();

        AntennaBehaviour {
            ping: ping::Behaviour::default(),
            identify: identify::Behaviour::new(identify_config),
            relay: relay_client,
            dcutr: dcutr::Behaviour::new(*local_peer_id),
            kademlia: kad::Behaviour::new(*local_peer_id, kad::store::MemoryStore::new(*local_peer_id)),
            mdns,
            signaling: json::Behaviour::<AntennaSignalingRequest, AntennaSignalingResponse>::new(
                [(StreamProtocol::new(ANTENNA_PROTOCOL), ProtocolSupport::Full)],
                request_response::Config::default().with_request_timeout(Duration::from_secs(5)),
            ),
            gossipsub,
        }
    }
}
