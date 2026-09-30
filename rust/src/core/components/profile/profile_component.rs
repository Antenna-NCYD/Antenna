#[derive(Default)]
pub struct ProfileComponent {
    pub(super) display_name: String,
}

impl ProfileComponent {
    pub(super) fn update(&mut self, display_name: String) {
        self.display_name = display_name;
    }
}
