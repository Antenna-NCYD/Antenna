use libp2p::core::ConnectedPoint;
use libp2p::multiaddr::Protocol;
use libp2p::Multiaddr;
use std::net::{Ipv4Addr, Ipv6Addr};

pub fn is_wan(addr: &Multiaddr) -> bool {
    if cfg!(feature = "end_to_end_tests") {
        return true;
    }
    addr.iter().any(|p| -> bool {
        match p {
            Protocol::Dns(h) | Protocol::Dns4(h) | Protocol::Dns6(h) | Protocol::Dnsaddr(h) => {
                let h = h.to_ascii_lowercase();
                !h.contains("local") && !h.contains(".lan")
            }
            Protocol::Ip4(ip) => is_public_ipv4(ip),
            Protocol::Ip6(ip) => is_public_ipv6(ip),
            _ => false,
        }
    })
}

pub fn is_not_localhost(addr: &Multiaddr) -> bool {
    addr.iter().any(|p| match p {
        Protocol::Dns(h) | Protocol::Dns4(h) | Protocol::Dns6(h) | Protocol::Dnsaddr(h) => {
            let h = h.to_ascii_lowercase();
            !h.contains("localhost")
        }
        Protocol::Ip4(ip) => !ip.is_loopback(),
        Protocol::Ip6(ip) => !ip.is_loopback(),
        _ => false,
    })
}

/// We only support TCP or quicv1
pub fn is_supported_protocol(addr: &Multiaddr) -> bool {
    if addr.iter().any(|p| {
        matches!(
            p,
            Protocol::WebTransport
                | Protocol::Ws(_)
                | Protocol::Wss(_)
                | Protocol::Tls
                | Protocol::WebRTCDirect
                | Protocol::WebRTC
        )
    }) {
        return false;
    }
    addr.iter()
        .any(|p| matches!(p, Protocol::Tcp(_) | Protocol::QuicV1))
}

pub fn is_relayed(addr: &Multiaddr) -> bool {
    addr.iter().any(|p| matches!(p, Protocol::P2pCircuit))
}

pub fn is_relayed_endpoint(endpoint: &ConnectedPoint) -> bool {
    match endpoint {
        ConnectedPoint::Dialer { address, .. } => is_relayed(address),
        ConnectedPoint::Listener {
            local_addr,
            send_back_addr,
        } => is_relayed(local_addr) || is_relayed(send_back_addr),
    }
}

fn is_public_ipv4(ip: Ipv4Addr) -> bool {
    !(ip.is_broadcast()
        || ip.is_private()
        || ip.is_loopback()
        || ip.is_link_local()
        || ip.is_multicast())
}

fn is_public_ipv6(ip: Ipv6Addr) -> bool {
    !(ip.is_multicast() || ip.is_loopback() || ip.is_multicast() || ip.is_unique_local())
}
