import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/ui/features/discovery/view/discovery.dart';

import '../service/discovery_service.dart';

class DiscoveryRepository {

  final NetworkService _networkService;

  DiscoveryRepository(this._networkService) {

  }


  // Future<List<String>> getUsers() {
  //   return _discoveryService.getUsers();
  // }

  void dispose() => _networkService.off(this);
}
