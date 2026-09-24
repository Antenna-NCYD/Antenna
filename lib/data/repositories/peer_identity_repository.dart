import '../../domain/models/antenna_events.g.dart';
import '../service/network_service.dart';

class PeerIdentityRepository {
  PeerIdentityRepository(this._networkService) {
    _networkService.on<PeerIdentifiedEvent>(this, _onPeerIdentified);
  }

  final NetworkService _networkService;

  void _onPeerIdentified(PeerIdentifiedEvent event) {}

  void dispose() => _networkService.off(this);
}
