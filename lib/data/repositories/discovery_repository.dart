import '../service/discovery_service.dart';

class DiscoveryRepository {
  final DiscoveryService _discoveryService;

  DiscoveryRepository(this._discoveryService);

  Future<List<String>> getUsers() {
    return _discoveryService.getUsers();
  }
}
