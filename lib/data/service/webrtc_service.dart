import 'dart:async';

import 'package:flutter_webrtc/flutter_webrtc.dart';

typedef PeerId = String;
typedef SDP = String;

class WebRTCService {

  final StreamController<MediaStream?> _localStreamController = StreamController.broadcast();
  final StreamController<MediaStream?> _remoteStreamController = StreamController.broadcast();


  // For now, we only consider one on one calls. However, we need to keep in
  // mind that we will implement group calls
  // TODO : Group call implementation, structure might change
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  String? _remotePeerId;

  WebRTCService() {

  }

  Future<SDP> initializeCall(String peerId, Future<void> Function(PeerId, RTCIceCandidate) sendIceCallback) async {
    _remotePeerId = peerId;
    await _initializePeerConnection(sendIceCallback);
    RTCSessionDescription offer = await _peerConnection!.createOffer();
    await _peerConnection!.setLocalDescription(offer);
    return offer.sdp!;
  }

  Future<void> _initializePeerConnection(Future<void> Function(PeerId, RTCIceCandidate) sendIceCallback) async {
    final Map<String, dynamic> config = {
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ]
    };

    _peerConnection = await createPeerConnection(config);

    _peerConnection!.onIceCandidate = (candidate) {
      if (_remotePeerId != null) {
        sendIceCallback(_remotePeerId!, candidate);
      }
    };

    _peerConnection!.onTrack = (event) {
      if (event.streams.isNotEmpty) {
        _remoteStreamController.add(event.streams[0]);
      }
    };

    _localStream = await navigator.mediaDevices.getUserMedia({
      'audio': {
        'echoCancellation': true,
        'noiseSuppression': true,
        'autoGainControl': false,
      },
      'video': false,
    });

    _localStream!.getTracks().forEach((track) {
      _peerConnection!.addTrack(track, _localStream!);
    });

    _localStreamController.add(_localStream);
  }
}