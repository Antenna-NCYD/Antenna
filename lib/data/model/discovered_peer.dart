class DiscoveredPeer {
  const DiscoveredPeer({required this.peerId, this.displayName});

  final String peerId;
  final String? displayName;
  // TODO : More field will be added

  String get label => displayName ?? peerId;
}
