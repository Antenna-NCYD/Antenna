use crate::core::antenna_engine::AntennaEngine;
use crate::utils::net_utils::{is_relayed, is_wan};
use libp2p::autonat;
use libp2p::autonat::NatStatus;
use libp2p::Multiaddr;

fn is_reachable_from_internet(address: &Multiaddr) -> bool {
    !is_relayed(address) && is_wan(address)
}

impl AntennaEngine {
    /// A failed AutoNAT probe means the tested address isn't reachable from outside.
    /// It only matters while no direct address has been confirmed.
    pub(crate) fn handle_autonat_client(&mut self, event: autonat::v2::client::Event) {
        if event.result.is_err() && self.nat_status == NatStatus::Unknown {
            self.set_nat_status(NatStatus::Private);
        }
    }

    pub(crate) fn on_external_addr_confirmed(&mut self, address: &libp2p::Multiaddr) {
        // Relayed and private addresses say nothing about reachability from the Internet, so they are ignored.
        if is_reachable_from_internet(address) {
            tracing::trace!("External address confirmed - Now public: {:?}", address);
            self.set_nat_status(NatStatus::Public(address.clone()));
        }
    }

    pub(crate) fn on_external_addr_expired(&mut self, address: &libp2p::Multiaddr) {
        if !is_reachable_from_internet(address) {
            return;
        }
        let has_direct = self
            .swarm
            .external_addresses()
            .any(is_reachable_from_internet);
        if !has_direct {
            tracing::trace!("No direct addresses available - Now private");
            self.set_nat_status(NatStatus::Private);
        }
    }

    fn set_nat_status(&mut self, status: NatStatus) {
        if self.nat_status != status {
            tracing::debug!("Nat status changed to {:?}", status);
            self.nat_status = status;
            // Not reachable directly: hold a relay reservation to stay reachable.
            self.ensure_reservation();
        }
    }
}
