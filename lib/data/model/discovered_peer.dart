import '../rust/api/model/discovered_peer.dart';

class DiscoveredPeer {
  String name;
  Set<String> addresses;
  // TODO : More field will be added

  DiscoveredPeer({this.name = '', Set<String>? addresses})
    : addresses = addresses != null ? Set.from(addresses) : {};

  static DiscoveredPeer from(DiscoveredPeerModel dpm) {
    return DiscoveredPeer(name: dpm.name, addresses: Set.from(dpm.multiaddrs));
  }
}
