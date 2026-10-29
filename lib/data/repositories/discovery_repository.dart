import 'package:flutter/foundation.dart';
import 'package:antenna/data/model/discovered_peer.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:logging/logging.dart';

typedef PeerId = String;

class DiscoveryRepository extends ChangeNotifier {
  final Logger _logger = Logger('antenna.discovery.repository');
  final NetworkService _networkService;

  final Map<PeerId, DiscoveredPeer> _discoveredPeers =
      <PeerId, DiscoveredPeer>{};

  List<DiscoveredPeer> get discoveredPeers => _discoveredPeers.values.toList();

  DiscoveredPeer? find(PeerId peerId) => _discoveredPeers[peerId];

  DiscoveryRepository(this._networkService) {
    _networkService.on<PeerDiscoveredEvent>(this, _handleDiscoveredPeer);
    _networkService.on<PeerInfoAcquiredEvent>(this, _handlePeerInfoAcquired);
    _networkService.on<PeerExpiredEvent>(this, _handleExpiredPeer);
  }

  /// Newly discovered peer. We only have its peerId for now
  void _handleDiscoveredPeer(PeerDiscoveredEvent event) {
    if (!_discoveredPeers.containsKey(event.peerId)) {
      _discoveredPeers[event.peerId] = DiscoveredPeer(peerId: event.peerId);
    }

    notifyListeners();
  }

  /// Got more information about the peer that we discovered
  void _handlePeerInfoAcquired(PeerInfoAcquiredEvent event) {
    if (!_discoveredPeers.containsKey(event.peerId)) {
      _logger.warning("Ignored peer info of undiscovered peer ${event.peerId}");
      return;
    }

    _discoveredPeers[event.peerId] = DiscoveredPeer(
      peerId: event.peerId,
      displayName: event.info.displayName,
    );
    notifyListeners();
  }

  void _handleExpiredPeer(PeerExpiredEvent event) {
    if (_discoveredPeers.remove(event.peerId) == null) {
      _logger.warning(
        "Got expired peer for ${event.peerId} but there's no match for it.",
      );
      return;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
    return _networkService.off(this);
  }
}
