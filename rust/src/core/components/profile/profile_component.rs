use crate::api::model::peer_profile::PeerProfile;

#[derive(Default)]
pub struct ProfileComponent {
    profile: Option<PeerProfile>,
}

impl ProfileComponent {
    pub(crate) fn update(&mut self, profile: PeerProfile) {
        self.profile = Some(profile);
    }

    pub(crate) fn current(&self) -> Option<PeerProfile> {
        self.profile.clone()
    }
}
