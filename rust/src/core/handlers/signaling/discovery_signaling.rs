use libp2p::request_response::{ResponseChannel};
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_response::AntennaSignalingResponse;

impl AntennaEngine {
    pub(super) fn handle_discovery_sendpeerinfo(&mut self, channel: ResponseChannel<AntennaSignalingResponse>) {
        // TODO : Get peer profile info and send it. For now, temp value.
        // TODO : One day, should be able to tell if they already acquainted themselves before (are friends, friend of a friend, etc)
        let res = AntennaSignalingResponse::PeerInfo { name: "Maurice".to_string() };
        let _ = self.swarm.behaviour_mut().signaling.send_response(channel, res);
    }
}