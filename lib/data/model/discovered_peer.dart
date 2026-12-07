import 'package:antenna/data/rust/api/model/peer_connection_status.dart';

class DiscoveredPeer {
  const DiscoveredPeer({
    required this.peerId,
    this.displayName,
    this.connectionStatus,
  });

  final String peerId;
  final String? displayName;
  final PeerConnectionStatus? connectionStatus;

  String get label => displayName ?? peerId;
}
