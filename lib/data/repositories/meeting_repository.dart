import 'dart:async';

import 'package:antenna/data/rust/api/antenna_domain_event.dart';
import 'package:antenna/data/service/webrtc_service.dart';
import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../service/network_service.dart';

typedef PeerId = String;

class MeetingRepository {
  final NetworkService _networkService;
  final WebRTCService _webRTCService;

  MeetingRepository(this._networkService, this._webRTCService) {
    _networkService.on<ReceivedCallOfferEvent>(this, _handleReceivedCall);
    _networkService.on<CallAcceptedEvent>(this, _handleAcceptedCall);
    _networkService.on<ReceivedIceCandidateEvent>(this, _handleReceivedIceCandidate);
    _networkService.on<CallCanceledEvent>(this, _handleEndCall);
    _networkService.on<CallRefusedEvent>(this, _handleEndCall);
    _networkService.on<CallEndedEvent>(this, _handleEndCall);
  }

  void _handleReceivedCall(ReceivedCallOfferEvent event) {
    _webRTCService.receiveCall(event);
  }
  void _handleAcceptedCall(CallAcceptedEvent event) {
    _webRTCService.acceptedCall(event);
  }
  void _handleReceivedIceCandidate(ReceivedIceCandidateEvent event) {
    _webRTCService.receiveCandidate(event);
  }
  void _handleEndCall(AntennaDomainEvent event) {
    _webRTCService.endCall();
  }

  Future<void> startCall(String peerId) async {
    String sdp = await _webRTCService.initializeCall(peerId, sendIceCandidate);
    sendCallOffer(peerId: peerId, sdp: sdp);
  }

  Future<void> sendCallOffer({required String peerId, required String sdp}) async {
    _networkService.send(StartCallCommand(peerId: peerId, sdp: sdp));
  }

  Future<void> sendIceCandidate(String remotePeerId, RTCIceCandidate candidate) async {
    _networkService.send(SendIceCandidateCommand(peerId: remotePeerId, candidate: candidate.candidate!, sdpMLineIndex: candidate.sdpMLineIndex!, sdpMId: candidate.sdpMid!));
  }

}
