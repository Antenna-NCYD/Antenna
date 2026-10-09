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
    _networkService.on<ReceivedIceCandidateEvent>(
      this,
      _handleReceivedIceCandidate,
    );
    _networkService.on<CallCanceledEvent>(this, _handleEndCall);
    _networkService.on<CallRefusedEvent>(this, _handleEndCall);
    _networkService.on<CallEndedEvent>(this, _handleEndCall);
  }

  Stream<CallState> get callState => _webRTCService.callState;

  void _handleReceivedCall(ReceivedCallOfferEvent event) {
    _webRTCService.receiveCall(event);
  }

  Future<void> _handleAcceptedCall(CallAcceptedEvent event) async {
    await _webRTCService.receivedAcceptedCall(event);
  }

  Future<void> _handleReceivedIceCandidate(
    ReceivedIceCandidateEvent event,
  ) async {
    await _webRTCService.receiveCandidate(event);
  }

  Future<void> _handleEndCall(AntennaDomainEvent event) async {
    late String peerId;
    switch (event) {
      case CallCanceledEvent cce:
        peerId = cce.peerId;
        break;
      case CallRefusedEvent cre:
        peerId = cre.peerId;
        break;
      case CallEndedEvent cee:
        peerId = cee.peerId;
        break;
      default:
        // TODO : Add error logger here once widely implemented
    }

    if (peerId == _webRTCService.remotePeerId) {
      await _webRTCService.endCall();
    }
  }

  Future<void> startCall(String peerId) async {
    String sdp = await _webRTCService.initializeCall(peerId, _sendIceCandidate);
    _sendCallOffer(peerId: peerId, sdp: sdp);
  }

  Future<void> acceptCall() async {
    RTCSessionDescription? answer = await _webRTCService.acceptCall(
      _sendIceCandidate,
    );
    _networkService.send(
      AcceptCallCommand(
        peerId: _webRTCService.remotePeerId!,
        sdp: answer!.sdp!,
      ),
    );
  }

  Future<void> endCall() async {
    if (_webRTCService.remotePeerId == null) return;

    // It should provoke a callback to _handleEndCall function
    await _networkService.send(EndCallCommand(peerId: _webRTCService.remotePeerId!));
  }

  Future<void> _sendCallOffer({
    required String peerId,
    required String sdp,
  }) async {
    _networkService.send(StartCallCommand(peerId: peerId, sdp: sdp));
  }

  Future<void> _sendIceCandidate(
    String remotePeerId,
    RTCIceCandidate candidate,
  ) async {
    _networkService.send(
      SendIceCandidateCommand(
        peerId: remotePeerId,
        candidate: candidate.candidate!,
        sdpMLineIndex: candidate.sdpMLineIndex!,
        sdpMId: candidate.sdpMid!,
      ),
    );
  }
}
