import 'dart:ui';

import 'package:antenna/data/rust/api/model/peer_connection_status.dart';
import 'package:flutter/material.dart';

class DiscoveredPeer {
  const DiscoveredPeer({required this.peerId, this.displayName, this.connectionStatus});

  final String peerId;
  final String? displayName;
  final PeerConnectionStatus? connectionStatus;

  String get label => displayName ?? peerId;

  Color get connectionStatusColor => switch (connectionStatus) {
    PeerConnectionStatus.direct => Colors.green,
    PeerConnectionStatus.relayed => Colors.blue,
    PeerConnectionStatus.disconnected => Colors.amber,
    PeerConnectionStatus.offline => Colors.grey,
    null => Colors.grey,
  };
}
