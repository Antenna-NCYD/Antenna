use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::{json, ProtocolSupport};
use libp2p::swarm::NetworkBehaviour;
use libp2p::{dcutr, kad, gossipsub, identify, mdns, ping, relay, request_response, PeerId, StreamProtocol, autonat};
use std::time::Duration;
use libp2p::swarm::behaviour::toggle::Toggle;

// TODO : à le déplacer
pub const ANTENNA_PROTOCOL: &str = "/antenna/1.0.0";
pub const ANTENNA_KADEMLIA_PROTOCOL: &str = "/antenna/kad/1.0.0";

#[flutter_rust_bridge::frb(ignore)]
#[derive(NetworkBehaviour)]
pub struct AntennaBehaviour {
    pub ping: ping::Behaviour,

    pub identify: identify::Behaviour,
    pub dcutr: dcutr::Behaviour,
    pub kademlia: kad::Behaviour<kad::store::MemoryStore>,
    pub mdns: mdns::tokio::Behaviour,
    pub autonat_client: autonat::v2::client::Behaviour,
    pub autonat_server: autonat::v2::server::Behaviour,
    pub relay_client: relay::client::Behaviour,
    pub relay_server: Toggle<relay::Behaviour>,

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
        ).unwrap();

        let mut kad_config = kad::Config::new(StreamProtocol::new(ANTENNA_KADEMLIA_PROTOCOL));
        kad_config.set_record_ttl(Some(Duration::from_secs(60 * 60 * 24)));
        kad_config.set_publication_interval(Some(Duration::from_secs(60 * 60)));
        kad_config.set_replication_interval(Some(Duration::from_secs(60 * 30)));

        AntennaBehaviour {
            ping: ping::Behaviour::default(),
            identify: identify::Behaviour::new(identify_config),
            dcutr: dcutr::Behaviour::new(*local_peer_id),
            kademlia: kad::Behaviour::with_config(*local_peer_id, kad::store::MemoryStore::new(*local_peer_id), kad_config),
            mdns,
            autonat_client: autonat::v2::client::Behaviour::new(rand::make_rng(), autonat::v2::client::Config::default()),
            autonat_server: autonat::v2::server::Behaviour::new(rand::make_rng()),
            relay_client: relay_client,
            relay_server: Some(relay::Behaviour::new(*local_peer_id, relay::Config::default())).into(), // TODO : Ajouter une condition selon si c'est un desktop? ou option user?
            signaling: json::Behaviour::<AntennaSignalingRequest, AntennaSignalingResponse>::new(
                [(StreamProtocol::new(ANTENNA_PROTOCOL), ProtocolSupport::Full)],
                request_response::Config::default().with_request_timeout(Duration::from_secs(5)),
            ),
            gossipsub,
        }
    }
}
