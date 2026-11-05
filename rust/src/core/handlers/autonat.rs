use crate::core::antenna_engine::AntennaEngine;
use crate::utils::net_utils::is_relayed;
use libp2p::autonat;
use libp2p::autonat::NatStatus;

impl AntennaEngine {
    /// A failed AutoNAT probe means the tested address isn't reachable from outside.
    /// It only matters while no direct address has been confirmed.
    pub(crate) fn handle_autonat_client(&mut self, event: autonat::v2::client::Event) {
        if event.result.is_err() && self.nat_status == NatStatus::Unknown {
            self.set_nat_status(NatStatus::Private);
        }
    }

    pub(crate) fn on_external_addr_confirmed(&mut self, address: &libp2p::Multiaddr) {
        // Relayed addresses say nothing about direct reachability, so they are ignored.
        if !is_relayed(address) {
            tracing::trace!("External address confirmed - Now public: {:?}", address);
            self.set_nat_status(NatStatus::Public(address.clone()));
        }
    }

    pub(crate) fn on_external_addr_expired(&mut self, address: &libp2p::Multiaddr) {
        // Relayed addresses say nothing about direct reachability, so they are ignored.
        if is_relayed(address) {
            return;
        }
        let has_direct = self.swarm.external_addresses().any(|a| !is_relayed(a));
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
