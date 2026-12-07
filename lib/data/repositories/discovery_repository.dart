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
    _networkService.on<PeerDiscoveredEvent>(_handleDiscoveredPeer);
    _networkService.on<ProfileAcquiredEvent>(_handleProfileAcquired);
    _networkService.on<PeerExpiredEvent>(_handleExpiredPeer);
    _networkService.on<PeerConnectionStatusChangedEvent>(
      _handleConnectionStatusChange,
    );
  }

  /// Newly discovered peer. We only have its peerId for now
  void _handleDiscoveredPeer(PeerDiscoveredEvent event) {
    if (!_discoveredPeers.containsKey(event.peerId)) {
      _discoveredPeers[event.peerId] = DiscoveredPeer(peerId: event.peerId);
    }

    notifyListeners();
  }

  /// Got more information about the peer that we discovered
  void _handleProfileAcquired(ProfileAcquiredEvent event) {
    if (!_discoveredPeers.containsKey(event.peerId)) {
      _logger.warning("Ignored profile of undiscovered peer ${event.peerId}");
      return;
    }

    // TODO: maybe peers shouldn't be immutable anymore. This means making an notification by stream instead of using ChangeNotifier
    final DiscoveredPeer oldPeer = _discoveredPeers[event.peerId]!;

    _discoveredPeers[event.peerId] = DiscoveredPeer(
      peerId: oldPeer.peerId,
      displayName: event.profile.displayName,
      connectionStatus: oldPeer.connectionStatus,
    );
    notifyListeners();
  }

  void _handleConnectionStatusChange(PeerConnectionStatusChangedEvent event) {
    if (!_discoveredPeers.containsKey(event.peerId)) {
      // The peer have been detected before official discovery (in identify).
      // Meaning that the peer discovered us before we did and has sent us it's identification.
      // We shouldn't ignore this event because the connection status won't be re-emitted if there's no change.
      _discoveredPeers[event.peerId] = DiscoveredPeer(
        peerId: event.peerId,
        connectionStatus: event.status,
      );
      notifyListeners();
      return;
    }

    final DiscoveredPeer oldPeer = _discoveredPeers[event.peerId]!;

    _discoveredPeers[event.peerId] = DiscoveredPeer(
      peerId: oldPeer.peerId,
      displayName: oldPeer.displayName,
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
