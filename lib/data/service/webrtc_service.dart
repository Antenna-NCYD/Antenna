import 'dart:async';
import 'dart:convert';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:http/http.dart' as http;

import '../../domain/models/antenna_events.g.dart';

typedef PeerId = String;
typedef SDP = String;

/// CallState enum is store in `webrtc_service.dart` file to indicate clearly
/// that it is only changed from there.
enum CallState { calling, ringing, accepted, ended }

class WebRTCService {
  final StreamController<CallState> _callStateController =
      StreamController.broadcast();

  // For now, we only consider one on one calls. However, we need to keep in
  // mind that we will implement group calls
  // TODO : Group call implementation, structure might change
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  String? _pendingSdpOffer;
  String? _remotePeerId;

  // flutter_webtrc sends many ice candidate depending on the number
  // of available interfaces, tries with ipv6 and ipv4, etc.
  // When we receive a call offer, and haven't initialized the peer connection
  // (haven't accepted the call), we store into the buffer.
  // https://stackoverflow.com/a/29266615
  final List<RTCIceCandidate> _remoteCandidatesBuffer = [];
  bool _isApplyingCandidates = false;

  String? get remotePeerId => _remotePeerId;
  Stream<CallState> get callState => _callStateController.stream;

  WebRTCService();

  void receiveCall(ReceivedCallOfferEvent event) {
    _remotePeerId = event.peerId;
    _pendingSdpOffer = event.sdp;
    _callStateController.add(CallState.ringing);
  }

  Future<void> receivedAcceptedCall(CallAcceptedEvent event) async {
    if (_peerConnection == null && _remotePeerId == null) return;

    // Reject unexpected peerId // TODO : Add logger warning message
    if (event.peerId != _remotePeerId!) return;

    _callStateController.add(CallState.accepted);

    await _peerConnection!.setRemoteDescription(
      RTCSessionDescription(event.sdp, 'answer'),
    );

    await _applyBufferedCandidates();
  }

  Future<RTCSessionDescription?> acceptCall(
    Future<void> Function(PeerId, RTCIceCandidate) sendIceCallback,
  ) async {
    if (_remotePeerId == null || _pendingSdpOffer == null) return null;

    _callStateController.add(CallState.accepted);

    await _initializePeerConnection(sendIceCallback);
    await _peerConnection!.setRemoteDescription(
      RTCSessionDescription(_pendingSdpOffer!, 'offer'),
    );

    await _applyBufferedCandidates();

    RTCSessionDescription answer = await _peerConnection!.createAnswer();
    await _peerConnection!.setLocalDescription(answer);

    _callStateController.add(CallState.accepted);
    _pendingSdpOffer = null;
    return answer;
  }

  Future<void> receiveCandidate(ReceivedIceCandidateEvent event) async {
    _remoteCandidatesBuffer.add(
      RTCIceCandidate(event.candidate, event.sdpMId, event.sdpMLineIndex),
    );
    await _applyBufferedCandidates();
  }

  Future<void> _applyBufferedCandidates() async {
    if (_peerConnection == null || _isApplyingCandidates) return;

    final remoteDescription = await _peerConnection!.getRemoteDescription();
    if (remoteDescription == null) return;

    _isApplyingCandidates = true;
    try {
      while (_remoteCandidatesBuffer.isNotEmpty) {
        final candidate = _remoteCandidatesBuffer.removeAt(0);
        await _peerConnection!.addCandidate(candidate);
      }
    } finally {
      _isApplyingCandidates = false;
    }
  }

  Future<void> endCall() async {
    await _cleanup();
    _callStateController.add(CallState.ended);
  }

  Future<SDP> initializeCall(
    String peerId,
    Future<void> Function(PeerId, RTCIceCandidate) sendIceCallback,
  ) async {
    _remotePeerId = peerId;
    await _initializePeerConnection(sendIceCallback);

    RTCSessionDescription offer = await _peerConnection!.createOffer();
    await _peerConnection!.setLocalDescription(offer);

    _callStateController.add(CallState.calling);
    return offer.sdp!;
  }

  Future<void> _initializePeerConnection(
    Future<void> Function(PeerId, RTCIceCandidate) sendIceCallback,
  ) async {
    const String turnApiToken = String.fromEnvironment(
      'TURN_SERVER_APP_API_TOKEN',
    );

    Map<String, dynamic> config = {
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ],
    };

    if (turnApiToken.isNotEmpty) {
      try {
        final response = await http
            .post(
              Uri.https(
                'rtc.live.cloudflare.com',
                '/v1/turn/keys/a4483f78fe97a09fb8fe3c717fb0e05c/credentials/generate-ice-servers',
              ),
              headers: {
                'Authorization': 'Bearer $turnApiToken',
                'Content-Type': 'application/json',
              },
              body: jsonEncode({'ttl': 7200}),
            )
            .timeout(const Duration(seconds: 5));

        if (response.statusCode == 200 || response.statusCode == 201) {
          config = jsonDecode(response.body) as Map<String, dynamic>;
        }
      } catch (_) {}
    }

    _peerConnection = await createPeerConnection(config);

    _peerConnection!.onIceCandidate = (candidate) {
      if (_remotePeerId != null) {
        sendIceCallback(_remotePeerId!, candidate);
      }
    };

    _localStream = await navigator.mediaDevices.getUserMedia({
      'audio': {
        'mandatory': {
          'echoCancellation': true,
          'googEchoCancellation': true,
          'googAutoGainControl': true,
          'googNoiseSuppression': true,
          'googHighpassFilter': true,
        },
        'optional': [],
      },
      'video': false,
    });

    for (final track in _localStream!.getTracks()) {
      await _peerConnection!.addTrack(track, _localStream!);
    }
  }

  Future<void> _cleanup() async {
    _localStream?.getTracks().forEach((track) => track.stop());
    await _localStream?.dispose();
    _localStream = null;
    await _peerConnection?.close();
    await _peerConnection?.dispose();
    _peerConnection = null;
    _remotePeerId = null;

    _remoteCandidatesBuffer.clear();
    _isApplyingCandidates = false;
  }
}
