import 'package:flutter/foundation.dart';
import 'package:antenna/data/model/discovered_peer.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:logger/logger.dart';

typedef PeerId = String;

class DiscoveryRepository extends ChangeNotifier {
  final Logger _logger = Logger();
  final NetworkService _networkService;

  final Map<PeerId, DiscoveredPeer> _discoveredPeers =
      <PeerId, DiscoveredPeer>{};

  List<DiscoveredPeer> get discoveredPeers => _discoveredPeers.values.toList();

  DiscoveryRepository(this._networkService) {
    _networkService.on<PeerDiscoveredEvent>(this, _handleDiscoveredPeer);
    _networkService.on<PeerInfoAcquiredEvent>(this, _handlePeerInfoAcquired);
    _networkService.on<AllDiscoveredPeersEvent>(this, _handleTruthSource);
    _networkService.on<PeerExpiredEvent>(this, _handleExpiredPeer);
    _networkService.on<PeerExpireMultiaddrEvent>(this, _handleExpiredMultiaddr);
  }

  /// Newly discovered peer. We only have its peerId for now
  void _handleDiscoveredPeer(PeerDiscoveredEvent event) {
    if (!_discoveredPeers.containsKey(event.peerId)) {
      _discoveredPeers[event.peerId] = DiscoveredPeer();
    }

    _discoveredPeers[event.peerId]!.name = event.peerId;
    _discoveredPeers[event.peerId]!.multiaddrs.add(event.address);
    notifyListeners();
  }

  /// Got more information about the peer that we discovered
  void _handlePeerInfoAcquired(PeerInfoAcquiredEvent event) {
    if (!_discoveredPeers.containsKey(event.peerId)) {
      _logger.w(
        "Received peer info without getting its address first.. Shouldn't have happenned.",
      );
      _discoveredPeers[event.peerId] = DiscoveredPeer();
    }

    _discoveredPeers[event.peerId]!.name = event.info.displayName;
    notifyListeners();
  }

  /// Truth source that comes from rust side.
  void _handleTruthSource(AllDiscoveredPeersEvent event) {
    _discoveredPeers.clear();
    event.peers.forEach((peerId, dp) {
      _discoveredPeers[peerId] = DiscoveredPeer.from(dp);
    });
    notifyListeners();
  }

  void _handleExpiredPeer(PeerExpiredEvent event) {
    if (_discoveredPeers.remove(event.peerId) == null) {
      _logger.w(
        "Got expired peer for ${event.peerId} but there's no match for it.",
      );
      return;
    }
    notifyListeners();
  }

  void _handleExpiredMultiaddr(PeerExpireMultiaddrEvent event) {
    if (!_discoveredPeers.containsKey(event.peerId)) {
      _logger.w(
        "Got expired multiaddr for ${event.peerId} but there's no match for it.",
      );
      return;
    }
    _discoveredPeers[event.peerId]!.multiaddrs.remove(event.multiaddr);
    // No need to notify client
  }

  @override
  void dispose() {
    super.dispose();
    return _networkService.off(this);
  }
}
