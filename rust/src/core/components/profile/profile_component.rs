use crate::api::model::peer_info::PeerInfo;

#[derive(Default)]
pub struct ProfileComponent {
    peer_info: Option<PeerInfo>,
}

impl ProfileComponent {
    pub(crate) fn update(&mut self, peer_info: PeerInfo) {
        self.peer_info = Some(peer_info);
    }

    pub(crate) fn peer_info(&self) -> Option<PeerInfo> {
        self.peer_info.clone()
    }
}
