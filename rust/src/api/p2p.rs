use std::time::Duration;
use futures::StreamExt;
use libp2p::{swarm::SwarmEvent, mdns};
use crate::frb_generated::StreamSink;

// Code généré par du AI à titre d'exemple -- preuve que la communication P2P fonctionne sur macos, IOS, et Android
pub fn start_p2p_node(sink: StreamSink<String>) -> anyhow::Result<()>{
    // We spawn the async libp2p loop on a background thread so it doesn't block
    std::thread::spawn(move || {
        async_std::task::block_on(async {
            let mut swarm = libp2p::SwarmBuilder::with_new_identity()
                .with_async_std()
                .with_tcp(
                    libp2p::tcp::Config::default(),
                    libp2p::noise::Config::new,
                    libp2p::yamux::Config::default,
                ).unwrap()
                .with_behaviour(|_key| {
                    mdns::async_io::Behaviour::new(
                        mdns::Config::default(),
                        _key.public().to_peer_id(),
                    ).unwrap()
                 }).unwrap()
                .with_swarm_config(|c| c.with_idle_connection_timeout(Duration::from_secs(60)))
                .build();

            // Tell the swarm to listen on all interfaces
            swarm.listen_on("/ip4/0.0.0.0/tcp/0".parse().unwrap()).unwrap();

            let _ = sink.add(format!("Local Peer ID: {}", swarm.local_peer_id()));

            // Loop and look for swarm events
            loop {
                match swarm.select_next_some().await {
                    SwarmEvent::Behaviour(mdns::Event::Discovered(list)) => {
                        for (peer_id, _multiaddr) in list {
                            let _ = sink.add(format!("mDNS discovered a new peer: {peer_id}"));
                        }
                    },
                    SwarmEvent::Behaviour(mdns::Event::Expired(list)) => {
                        for (peer_id, _multiaddr) in list {
                            let _ = sink.add(format!("mDNS discover peer has expired: {peer_id}"));
                        }
                    },
                    SwarmEvent::NewListenAddr { address, .. } => {
                        let _ = sink.add(format!("Local node is listening on {address}"));
                    }
                    _ => {}
                }
            }
        });
    });

    Ok(())
}
