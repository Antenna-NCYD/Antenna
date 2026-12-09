import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

import '../../domain/models/antenna_events.g.dart';
import '../model/discovered_peer.dart';
import '../service/network_service.dart';

typedef PeerId = String;

class DiscoveryRepository extends ChangeNotifier {
  final Logger _logger = Logger('antenna.discovery.repository');
  final NetworkService _networkService;

  final Map<PeerId, DiscoveredPeer> _discoveredPeers =
      <PeerId, DiscoveredPeer>{};

  List<DiscoveredPeer> get discoveredPeers => _discoveredPeers.values.toList();

  DiscoveredPeer? find(PeerId peerId) => _discoveredPeers[peerId];

  DiscoveryRepository(this._networkService) {
    _networkService.on<PeerDiscoveredEvent>(_handleDiscoveredPeer);
    _networkService.on<ProfileAcquiredEvent>(_handleProfileAcquired);
    _networkService.on<PeerExpiredEvent>(_handleExpiredPeer);
    _networkService.on<PeerConnectionStatusChangedEvent>(
      _handleConnectionStatusChange,
    );
  }

  /// Newly discovered peer. We only have its peerId for now
  void _handleDiscoveredPeer(PeerDiscoveredEvent event) {
    _discoveredPeers.putIfAbsent(
      event.peerId,
      () => DiscoveredPeer(peerId: event.peerId),
    );
    notifyListeners();
  }

  /// Got more information about the peer that we discovered
  void _handleProfileAcquired(ProfileAcquiredEvent event) {
    final peer = _discoveredPeers[event.peerId];
    if (peer == null) {
      _logger.warning("Ignored profile of undiscovered peer ${event.peerId}");
      return;
    }

    _discoveredPeers[event.peerId] = peer.copyWith(
      displayName: event.profile.displayName,
    );
    notifyListeners();
  }

  void _handleConnectionStatusChange(PeerConnectionStatusChangedEvent event) {
    // The peer have been detected before official discovery (in identify).
    // Meaning that the peer discovered us before we did and has sent us it's identification.
    // We shouldn't ignore this event because the connection status won't be re-emitted if there's no change.
    final peer =
        _discoveredPeers[event.peerId] ?? DiscoveredPeer(peerId: event.peerId);

    _discoveredPeers[event.peerId] = peer.copyWith(
      connectionStatus: event.status,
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
}
