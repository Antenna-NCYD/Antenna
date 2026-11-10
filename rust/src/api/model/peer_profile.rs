use flutter_rust_bridge::frb;
use serde::{Deserialize, Serialize};

#[frb]
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PeerProfile {
    pub display_name: String,
}
