use crate::core::components::profile::profile_component::ProfileComponent;
use crate::data::antenna_response::AntennaSignalingResponse;

impl ProfileComponent {
    pub(crate) fn handle_sync_profile(&mut self, display_name: String) {
        self.update(display_name);
    }

    pub(crate) fn to_peer_info(&self) -> AntennaSignalingResponse {
        AntennaSignalingResponse::PeerInfo {
            name: self.display_name.clone(),
        }
    }
}
