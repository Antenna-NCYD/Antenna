use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use libp2p::request_response::{json, ProtocolSupport};
use libp2p::swarm::behaviour::toggle::Toggle;
use libp2p::swarm::NetworkBehaviour;
use libp2p::{
    autonat, dcutr, gossipsub, identify, kad, mdns, ping, relay, request_response, PeerId,
    StreamProtocol,
};
use std::time::Duration;

pub const ANTENNA_PROTOCOL: &str = "/antenna/1.0.0";
pub const IPFS: &[&str] = if cfg!(not(feature = "dht_integration_tests")) {
    &[
        "/dnsaddr/bootstrap.libp2p.io",
        // "/dns4/sing-1.bootstrap.ipni.io/udp/4001/quic-v1",
        // "/dns4/sing-1.bootstrap.ipni.io/tcp/4001",
        // "/dns4/lith-1.bootstrap.ipni.io/udp/4001/quic-v1",
        // "/dns4/lith-1.bootstrap.ipni.io/tcp/4001",
        // "/dns4/chic-1.bootstrap.ipni.io/udp/4001/quic-v1",
        // "/dns4/chic-1.bootstrap.ipni.io/tcp/4001",
    ]
} else {
    &[
        // Those addresses are for integration tests only, run within the same network as gitlab runners
        "/dnsaddr/test-domain-for-antenna.org",
        "/dnsaddr/node-antenna-s3-dht.home.ht",
        "/dns4/test-domain-for-antenna.org/udp/4001/quic-v1",
        "/dns4/test-domain-for-antenna.org/tcp/4001",
        "/dns4/node-antenna-s3-dht.home.ht/udp/4001/quic-v1",
        "/dns4/node-antenna-s3-dht.home.ht/tcp/4001",
        "/ip4/192.168.0.166/udp/4001/quic-v1",
        "/ip4/192.168.0.166/tcp/4001",
    ]
};

#[flutter_rust_bridge::frb(ignore)]
#[derive(NetworkBehaviour)]
pub struct AntennaBehaviour {
    pub ping: ping::Behaviour,

    pub identify: identify::Behaviour,
    pub dcutr: dcutr::Behaviour,
    pub kademlia: kad::Behaviour<kad::store::MemoryStore>,
    pub mdns: Toggle<mdns::tokio::Behaviour>,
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
        let mdns = Some(mdns::tokio::Behaviour::new(mdns::Config::default(), *local_peer_id).unwrap());

        let gossipsub = gossipsub::Behaviour::new(
            gossipsub::MessageAuthenticity::Signed(key_pair.clone()),
            gossipsub::ConfigBuilder::default().build().unwrap(),
        )
        .unwrap();

        let mut kad_config = kad::Config::new(if cfg!(not(feature = "dht_integration_tests")) {
            kad::PROTOCOL_NAME
        } else {
            StreamProtocol::new("/ipfs/lan/kad/1.0.0")
        });
        // Fewer parallel dials per query, and no automatic bootstrap every 5 minutes.
        // The engine bootstraps once by itself.
        kad_config.set_parallelism(NonZeroUsize::new(2).unwrap());
        kad_config.set_query_timeout(Duration::from_secs(30));
        kad_config.set_periodic_bootstrap_interval(None);

        let mut kademlia = kad::Behaviour::with_config(
            *local_peer_id,
            kad::store::MemoryStore::new(*local_peer_id),
            kad_config,
        );
        kademlia.set_mode(Some(kad::Mode::Client));

        AntennaBehaviour {
            ping: ping::Behaviour::default(),
            identify: identify::Behaviour::new(identify_config),
            dcutr: dcutr::Behaviour::new(*local_peer_id),
            kademlia,
            mdns: mdns.into(),
            autonat_client: autonat::v2::client::Behaviour::new(
                rand::make_rng(),
                autonat::v2::client::Config::default(),
            ),
            autonat_server: autonat::v2::server::Behaviour::new(rand::make_rng()),
            relay_client,
            relay_server: None.into(), // TODO : est un server selon si c'est un desktop ou si l'utilisateur active l'option (desktop ou mobile)
            signaling: json::Behaviour::<AntennaSignalingRequest, AntennaSignalingResponse>::new(
                [(StreamProtocol::new(ANTENNA_PROTOCOL), ProtocolSupport::Full)],
                request_response::Config::default().with_request_timeout(Duration::from_secs(5)),
            ),
            gossipsub,
        }
    }
}
