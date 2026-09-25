import '../rust/api/model/discovered_peer.dart';

class DiscoveredPeer {
  String name = "";
  Set<String> addresses = {};
  // TODO : More field will be added

  static DiscoveredPeer from(DiscoveredPeerModel dpm) {
    DiscoveredPeer discoveredPeer = DiscoveredPeer();
    discoveredPeer.name = dpm.name;
    discoveredPeer.addresses = dpm.addresses;
    return discoveredPeer;
  }
}
