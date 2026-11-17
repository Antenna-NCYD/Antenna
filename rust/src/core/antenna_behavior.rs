use crate::core::components::peer_reachability::antenna_peers::AntennaPeers;
use crate::core::connection_keep_alive::KeepAliveBehaviour;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;
use anyhow::Context;
use libp2p::kad::store::MemoryStore;
use libp2p::request_response::{json, ProtocolSupport};
use libp2p::swarm::behaviour::toggle::Toggle;
use libp2p::swarm::NetworkBehaviour;
use libp2p::{
    autonat, dcutr, gossipsub, identify, kad, mdns, ping, relay, request_response, Multiaddr,
    PeerId, StreamProtocol,
};
use std::num::NonZeroUsize;
use std::time::{Duration, Instant};

// /// Cap established connections to help with cpu usage
// const MAX_ESTABLISHED_CONNECTIONS: u32 = if cfg!(any(target_os = "android", target_os = "ios")) {
//     24
// } else {
//     48
// };

const RELAY_CIRCUIT_MAX_DURATION: Duration = Duration::from_secs(60 * 60);
const RELAY_CIRCUIT_MAX_BYTES: u64 = 64 * 1024 * 1024;

pub const ANTENNA_PROTOCOL: &str = "/antenna/1.0.0";
pub const IPFS: &[&str] = if cfg!(not(feature = "dht_integration_tests")) {
    &[
        "/dnsaddr/bootstrap.libp2p.io",
        "/dns4/sing-1.bootstrap.ipni.io/udp/4001/quic-v1",
        "/dns4/sing-1.bootstrap.ipni.io/tcp/4001",
        "/dns4/lith-1.bootstrap.ipni.io/udp/4001/quic-v1",
        "/dns4/lith-1.bootstrap.ipni.io/tcp/4001",
        "/dns4/chic-1.bootstrap.ipni.io/udp/4001/quic-v1",
        "/dns4/chic-1.bootstrap.ipni.io/tcp/4001",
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

#[derive(NetworkBehaviour)]
pub struct AntennaBehaviour {
    //pub connection_limits: connection_limits::Behaviour,
    pub ping: ping::Behaviour,
    /// Keeps the connections of a limited number of antenna peers alive.
    pub keep_alive: KeepAliveBehaviour,

    pub identify: identify::Behaviour,
    pub dcutr: dcutr::Behaviour,
    pub kademlia: Toggle<kad::Behaviour<MemoryStore>>,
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
        peers: AntennaPeers,
    ) -> anyhow::Result<Self> {
        let identify_config =
            identify::Config::new(ANTENNA_PROTOCOL.to_string(), key_pair.public());
        let mdns = Some(
            mdns::tokio::Behaviour::new(mdns::Config::default(), *local_peer_id)
                .context("creating mDNS behaviour")?,
        );

        let gossipsub_config = gossipsub::ConfigBuilder::default()
            .build()
            .context("building gossipsub config")?;
        let gossipsub = gossipsub::Behaviour::new(
            gossipsub::MessageAuthenticity::Signed(key_pair.clone()),
            gossipsub_config,
        )
        .map_err(anyhow::Error::msg)
        .context("creating gossipsub behaviour")?;

        let ping_config = ping::Config::new()
            .with_interval(Duration::from_secs(10))
            .with_timeout(Duration::from_secs(20));

        Ok(AntennaBehaviour {
            // connection_limits: connection_limits::Behaviour::new(
            //     connection_limits::ConnectionLimits::default()
            //         .with_max_established(Some(MAX_ESTABLISHED_CONNECTIONS))
            //         .with_max_established_per_peer(Some(16))
            //         .with_max_pending_outgoing(Some(16))
            //         .with_max_pending_incoming(Some(16)),
            // ),
            ping: ping::Behaviour::new(ping_config),
            keep_alive: KeepAliveBehaviour::default(),
            identify: identify::Behaviour::new(identify_config),
            dcutr: dcutr::Behaviour::new(*local_peer_id),
            kademlia: Some(AntennaBehaviour::make_kademlia(local_peer_id)).into(),
            mdns: mdns.into(),
            autonat_client: autonat::v2::client::Behaviour::new(
                rand::make_rng(),
                autonat::v2::client::Config::default(),
            ),
            autonat_server: autonat::v2::server::Behaviour::new(rand::make_rng()),
            relay_client,
            relay_server: AntennaBehaviour::make_relay_server(local_peer_id, peers).into(),
            signaling: json::Behaviour::<AntennaSignalingRequest, AntennaSignalingResponse>::new(
                [(StreamProtocol::new(ANTENNA_PROTOCOL), ProtocolSupport::Full)],
                request_response::Config::default().with_request_timeout(Duration::from_secs(5)),
            ),
            gossipsub,
        })
    }

    pub fn make_kademlia(local_peer_id: &PeerId) -> kad::Behaviour<MemoryStore> {
        let mut kad_config = kad::Config::new(if cfg!(not(feature = "dht_integration_tests")) {
            kad::PROTOCOL_NAME
        } else {
            StreamProtocol::new("/ipfs/lan/kad/1.0.0")
        });
        // Fewer parallel dials per query, and no automatic bootstrap every 5 minutes.
        // The engine bootstraps once by itself.
        if let Some(parallelism) = NonZeroUsize::new(2) {
            kad_config.set_parallelism(parallelism);
        }
        kad_config.set_query_timeout(Duration::from_secs(30));
        kad_config.set_periodic_bootstrap_interval(None);

        let mut kademlia = kad::Behaviour::with_config(
            *local_peer_id,
            kad::store::MemoryStore::new(*local_peer_id),
            kad_config,
        );
        kademlia.set_mode(Some(kad::Mode::Client));

        kademlia
    }

    pub fn make_relay_server(
        local_peer_id: &PeerId,
        peers: AntennaPeers,
    ) -> Option<relay::Behaviour> {
        if cfg!(any(target_os = "android", target_os = "ios")) {
            None
        } else {
            let mut relay_config = relay::Config {
                max_reservations: 64,
                max_circuits: 32,
                max_circuit_duration: RELAY_CIRCUIT_MAX_DURATION,
                max_circuit_bytes: RELAY_CIRCUIT_MAX_BYTES,
                ..Default::default()
            };
            // Only Antenna peers may reserve a slot or open a circuit.
            let reservation_peers = peers.clone();
            relay_config.reservation_rate_limiters.push(Box::new(
                move |peer_id: PeerId, addr: &Multiaddr, now: Instant| {
                    reservation_peers.relay_access_check(peer_id, addr, now)
                },
            ));
            relay_config.circuit_src_rate_limiters.push(Box::new(
                move |peer_id: PeerId, addr: &Multiaddr, now: Instant| {
                    peers.relay_access_check(peer_id, addr, now)
                },
            ));
            Some(relay::Behaviour::new(*local_peer_id, relay_config))
        }
    }
}
