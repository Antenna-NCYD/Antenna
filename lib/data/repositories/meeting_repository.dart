import 'dart:async';

import 'package:antenna/data/rust/api/antenna_domain_event.dart';
import 'package:antenna/data/service/webrtc_service.dart';
import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../service/network_service.dart';

typedef PeerId = String;

class MeetingRepository {
  static const Duration unansweredCallTimeout = Duration(seconds: 45);

  final NetworkService _networkService;
  final WebRTCService _webRTCService;
  Timer? _unansweredCallTimer;
  bool _isCalling = false;

  MeetingRepository(this._networkService, this._webRTCService) {
    _networkService.on<ReceivedCallOfferEvent>(_handleReceivedCall);
    _networkService.on<CallAcceptedEvent>(_handleAcceptedCall);
    _networkService.on<ReceivedIceCandidateEvent>(_handleReceivedIceCandidate);
    _networkService.on<CallEndedEvent>(_handleEndCall);
    _networkService.on<OutboundFailureEvent>(_handleOutboundFailure);
  }

  Stream<CallState> get callState => _webRTCService.callState;

  void _handleReceivedCall(ReceivedCallOfferEvent event) {
    if (_webRTCService.receiveCall(event)) {
      _startUnansweredCallTimer();
    }
  }

  void _handleAcceptedCall(CallAcceptedEvent event) {
    _stopUnansweredCallTimer();
    _webRTCService.receivedAcceptedCall(event);
  }

  void _handleOutboundFailure(OutboundFailureEvent event) {
    if (_isCalling && event.peerId == _webRTCService.remotePeerId) {
      endCall();
    }
  }

  void _startUnansweredCallTimer() {
    _unansweredCallTimer?.cancel();
    _unansweredCallTimer = Timer(unansweredCallTimeout, endCall);
  }

  void _stopUnansweredCallTimer() {
    _unansweredCallTimer?.cancel();
    _unansweredCallTimer = null;
    _isCalling = false;
  }

  void _handleReceivedIceCandidate(ReceivedIceCandidateEvent event) {
    _webRTCService.receiveCandidate(event);
  }

  void _handleEndCall(AntennaDomainEvent event) {
    late String peerId;
    switch (event) {
      case CallEndedEvent cee:
        peerId = cee.peerId;
        break;
      default:
      // TODO : Add error logger here once widely implemented
    }

    if (peerId == _webRTCService.remotePeerId) {
      _stopUnansweredCallTimer();
      _webRTCService.endCall();
    }
  }

  Future<void> startCall(String peerId) async {
    String sdp = await _webRTCService.initializeCall(peerId, _sendIceCandidate);
    _sendCallOffer(peerId: peerId, sdp: sdp);
    _isCalling = true;
    _startUnansweredCallTimer();
  }

  Future<void> acceptCall() async {
    _stopUnansweredCallTimer();
    RTCSessionDescription? answer = await _webRTCService.acceptCall(
      _sendIceCandidate,
    );

    if (answer == null) return;

    _networkService.send(
      AcceptCallCommand(peerId: _webRTCService.remotePeerId!, sdp: answer.sdp!),
    );
  }

  void endCall() {
    _stopUnansweredCallTimer();
    if (_webRTCService.remotePeerId == null) return;

    // It should provoke a callback to _handleEndCall function
    _networkService.send(EndCallCommand(peerId: _webRTCService.remotePeerId!));
  }

  void _sendCallOffer({required String peerId, required String sdp}) {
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
