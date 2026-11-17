use libp2p::multiaddr::Protocol;
use libp2p::Multiaddr;
use std::net::{Ipv4Addr, Ipv6Addr};

pub fn is_wan(addr: &Multiaddr) -> bool {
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

fn is_public_ipv4(ip: Ipv4Addr) -> bool {
    !(ip.is_broadcast()
        || ip.is_private()
        || ip.is_loopback()
        || ip.is_link_local()
        || ip.is_multicast()
        || ip.is_unspecified())
}

fn is_public_ipv6(ip: Ipv6Addr) -> bool {
    !(ip.is_multicast()
        || ip.is_loopback()
        || ip.is_unique_local()
        || ip.is_unicast_link_local()
        || ip.is_unspecified())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn address(text: &str) -> Multiaddr {
        text.parse().expect("test address should be valid")
    }

    #[test]
    fn private_addresses_are_not_wan() {
        assert!(!is_wan(&address("/ip4/10.0.0.230/tcp/4001")));
        assert!(!is_wan(&address("/ip4/172.24.80.1/udp/4001/quic-v1")));
        assert!(!is_wan(&address("/ip4/192.168.1.20/tcp/4001")));
        assert!(!is_wan(&address("/ip6/fe80::1/tcp/4001")));
        assert!(!is_wan(&address("/ip6/fd12:3456::1/tcp/4001")));
    }

    #[test]
    fn public_addresses_are_wan() {
        assert!(is_wan(&address("/ip4/203.0.113.7/tcp/4001")));
        assert!(is_wan(&address("/ip6/2001:db8::1/udp/4001/quic-v1")));
        assert!(is_wan(&address("/dns4/relay.example.org/tcp/4001")));
    }
}
