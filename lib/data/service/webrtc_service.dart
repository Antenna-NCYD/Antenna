import 'dart:async';

import 'package:flutter_webrtc/flutter_webrtc.dart';

import '../../domain/models/antenna_events.g.dart';

typedef PeerId = String;
typedef SDP = String;

class WebRTCService {
  final StreamController<String> _callStateController =
      StreamController.broadcast();

  // For now, we only consider one on one calls. However, we need to keep in
  // mind that we will implement group calls
  // TODO : Group call implementation, structure might change
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  String? _pendingSdpOffer;
  String? _remotePeerId;

  String? get remotePeerId => _remotePeerId;
  Stream<String> get callState => _callStateController.stream;

  WebRTCService();

  void receiveCall(ReceivedCallOfferEvent event) {
    _remotePeerId = event.peerId;
    _pendingSdpOffer = event.sdp;
    _callStateController.add('ringing');
  }

  Future<void> receivedAcceptedCall(CallAcceptedEvent event) async {
    if (_peerConnection == null) return;

    _callStateController.add('accepted');

    await _peerConnection!.setRemoteDescription(
      RTCSessionDescription(event.sdp, 'answer'),
    );
  }

  Future<RTCSessionDescription?> acceptCall(
    Future<void> Function(PeerId, RTCIceCandidate) sendIceCallback,
  ) async {
    if (_remotePeerId == null || _pendingSdpOffer == null) return null;

    await _initializePeerConnection(sendIceCallback);
    await _peerConnection!.setRemoteDescription(
      RTCSessionDescription(_pendingSdpOffer!, 'offer'),
    );
    RTCSessionDescription answer = await _peerConnection!.createAnswer();
    await _peerConnection!.setLocalDescription(answer);
    _callStateController.add('accepted');
    _pendingSdpOffer = null;
    return answer;
  }

  Future<void> receiveCandidate(ReceivedIceCandidateEvent event) async {
    if (_peerConnection == null) return;

    await _peerConnection!.addCandidate(
      RTCIceCandidate(event.candidate, event.sdpMId, event.sdpMLineIndex),
    );
  }

  Future<void> endCall() async {
    await _cleanup();
    _callStateController.add('ended');
  }

  Future<SDP> initializeCall(
    String peerId,
    Future<void> Function(PeerId, RTCIceCandidate) sendIceCallback,
  ) async {
    //await _cleanup();
    _remotePeerId = peerId;
    await _initializePeerConnection(sendIceCallback);
    RTCSessionDescription offer = await _peerConnection!.createOffer();
    await _peerConnection!.setLocalDescription(offer);
    _callStateController.add("calling");
    return offer.sdp!;
  }

  Future<void> _initializePeerConnection(
    Future<void> Function(PeerId, RTCIceCandidate) sendIceCallback,
  ) async {
    final Map<String, dynamic> config = {
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ],
    };

    _peerConnection = await createPeerConnection(config);

    _peerConnection!.onIceCandidate = (candidate) {
      if (_remotePeerId != null) {
        sendIceCallback(_remotePeerId!, candidate);
      }
    };

    _localStream = await navigator.mediaDevices.getUserMedia({
      'audio': {
        'mandatory': {
          'echoCancellation':
              true, // Switch to false if testing high-quality music/audio
          'googEchoCancellation': true,
          'googAutoGainControl': true,
          'googNoiseSuppression': true,
          'googHighpassFilter': true,
        },
        'optional': [],
      },
      'video': false,
    });

    _localStream!.getTracks().forEach((track) {
      _peerConnection!.addTrack(track, _localStream!);
    });
  }

  Future<void> _cleanup() async {
    _localStream?.getTracks().forEach((track) => track.stop());
    await _localStream?.dispose();
    _localStream = null;
    await _peerConnection?.close();
    await _peerConnection?.dispose();
    _peerConnection = null;
    _remotePeerId = null;
  }
}
