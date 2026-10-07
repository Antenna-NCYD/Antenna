import 'dart:async';

import 'package:antenna/data/service/webrtc_service.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../service/network_service.dart';

typedef PeerId = String;

class MeetingRepository {
  MeetingRepository(this._networkService, this._webRTCService);

  final StreamController<String> _callStateController = StreamController.broadcast();

  final NetworkService _networkService;
  final WebRTCService _webRTCService;

  Future<void> startCall(String peerId) async {
    String sdp = await _webRTCService.initializeCall(peerId, sendIceCandidate);
    _callStateController.add("Calling...");
    sendCallOffer(peerId: peerId, sdp: sdp);
  }

  Future<void> sendCallOffer({required String peerId, required String sdp}) async {
    _networkService.send(StartCallCommand(peerId: peerId, sdp: sdp));
  }

  Future<void> sendIceCandidate(String remotePeerId, RTCIceCandidate candidate) async {
    _networkService.send(SendIceCandidateCommand(peerId: remotePeerId, candidate: candidate.candidate!, sdpMLineIndex: candidate.sdpMLineIndex!, sdpMId: candidate.sdpMid!));
  }

}
