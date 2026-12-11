import '../rust/api/model/peer_connection_status.dart';

class DiscoveredPeer {
  const DiscoveredPeer({
    required this.peerId,
    this.displayName,
    this.connectionStatus = PeerConnectionStatus.offline,
  });

  final String peerId;
  final String? displayName;
  final PeerConnectionStatus connectionStatus;

  String get label => displayName ?? peerId;

  DiscoveredPeer copyWith({
    String? displayName,
    PeerConnectionStatus? connectionStatus,
  }) => DiscoveredPeer(
    peerId: peerId,
    displayName: displayName ?? this.displayName,
    connectionStatus: connectionStatus ?? this.connectionStatus,
  );
}
