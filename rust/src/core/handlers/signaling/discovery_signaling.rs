use libp2p::request_response::{InboundRequestId, OutboundRequestId, ResponseChannel};
use crate::core::antenna_engine::AntennaEngine;
use crate::data::antenna_request::AntennaSignalingRequest;
use crate::data::antenna_response::AntennaSignalingResponse;

impl AntennaEngine {
    pub(crate) fn handle_discovery_request_message(&mut self, request_id: InboundRequestId, request: AntennaSignalingRequest, channel: ResponseChannel<AntennaSignalingResponse>) {
        
    }
    
    pub(crate) fn handle_discovery_response_message(&mut self, request_id: OutboundRequestId, response: AntennaSignalingResponse) {
        
    }
}