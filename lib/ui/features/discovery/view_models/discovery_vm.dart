import 'package:antenna/data/repositories/discovery_repository.dart';

class DiscoveryViewModel {
  final DiscoveryRepository _discoveryRepository;

  DiscoveryViewModel(this._discoveryRepository);

  Future<List<String>> getUsers() async {
    final result = await _discoveryRepository.getUsers();
    return result;
  }
}
