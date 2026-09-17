use crate::api::antenna_domain_event::AntennaDomainEvent;
use crate::frb_generated::StreamSink;

// pub fn start_node(sink: StreamSink<String>, event: AntennaDomainEvent) -> anyhow::Result<()>{
//     // We spawn the async libp2p loop on a background thread so it doesn't block
// 
//     match event {
//         AntennaDomainEvent::Text(str) => {
//             let _ = sink.add(format!("Received event: {:?}", str));
//         },
//         AntennaDomainEvent::PeerDiscovered { .. } | AntennaDomainEvent::PeerExpired { .. } => todo!()
//     }
// 
// 
// 
//     Ok(())
// }
