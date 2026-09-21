use std::ptr::{null, null_mut};
use std::time::Duration;
use futures::StreamExt;
use libp2p::{swarm::SwarmEvent, mdns, gossipsub};
use libp2p::swarm::NetworkBehaviour;
use crate::frb_generated::StreamSink;

#[derive(NetworkBehaviour)]
#[flutter_rust_bridge::frb(ignore)]
pub struct MyBehaviour {
    pub gossipsub: gossipsub::Behaviour,
    pub mdns: mdns::async_io::Behaviour,
}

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
                .with_behaviour(|key| {
                    // Initialize mDNS
                    let mdns = mdns::async_io::Behaviour::new(
                        mdns::Config::default(),
                        key.public().to_peer_id(),
                    ).unwrap();

                    // Initialize Gossipsub
                    let gossipsub_config = gossipsub::ConfigBuilder::default().build().unwrap();
                    let gossipsub = gossipsub::Behaviour::new(
                        gossipsub::MessageAuthenticity::Signed(key.clone()),
                        gossipsub_config,
                    ).unwrap();

                    Ok(MyBehaviour { mdns, gossipsub })
                }).unwrap()
                .with_swarm_config(|c| c.with_idle_connection_timeout(Duration::from_secs(60)))
                .build();

            // Tell the swarm to listen on all interfaces
            swarm.listen_on("/ip4/0.0.0.0/tcp/0".parse().unwrap()).unwrap();

            let _ = sink.add(format!("Local Peer ID: {}", swarm.local_peer_id()));

            let topic = gossipsub::IdentTopic::new("test-net");
            let _ = swarm.behaviour_mut().gossipsub.subscribe(&topic);

            let message = "Ceci est un message";

            let mut recumessage: bool = false;


            // Loop and look for swarm events
            loop {
                if !(recumessage) {
                    let _ = sink.add(format!("enovyé message..."));
                    if let Err(e) =  swarm.behaviour_mut().gossipsub.publish(topic.clone(), message.as_bytes()) {
                        let _ = sink.add(format!("erreur : {}", e.to_string()));
                    }
                }
                match swarm.select_next_some().await {
                    SwarmEvent::Behaviour(MyBehaviourEvent::Mdns(mdns::Event::Discovered(list))) => {
                        for (peer_id, _multiaddr) in list {
                            let _ = sink.add(format!("mDNS discovered a new peer: {peer_id}"));
                            swarm.behaviour_mut().gossipsub.add_explicit_peer(&peer_id);
                        }
                    },
                    SwarmEvent::Behaviour(MyBehaviourEvent::Mdns(mdns::Event::Expired(list))) => {
                        for (peer_id, _multiaddr) in list {
                            let _ = sink.add(format!("mDNS discover peer has expired: {peer_id}"));
                            swarm.behaviour_mut().gossipsub.remove_explicit_peer(&peer_id);
                        }
                    },
                    SwarmEvent::Behaviour(MyBehaviourEvent::Gossipsub(gossipsub::Event::Message {
                        propagation_source: peer_id,
                        message_id: id,
                        message,
                    })) => {
                        let msg_str = format!(
                            "Got message: '{}' with id: {id} from peer: {peer_id}",
                            String::from_utf8_lossy(&message.data));
                        let _ = sink.add(msg_str);
                        recumessage = true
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

// async fn main() {
//     let sink_vide = Option::None;
//     let _ = start_p2p_node(sink_vide);
// }