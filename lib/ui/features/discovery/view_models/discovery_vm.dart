import 'package:antenna/data/repositories/discovery_repository.dart';
import 'package:antenna/data/repositories/meeting_repository.dart';

class DiscoveryViewModel {
  final DiscoveryRepository _discoveryRepository;
  final MeetingRepository _meetingRepository;

  DiscoveryViewModel(this._discoveryRepository, this._meetingRepository);

  Future<List<String>> getUsers() async {
    final result = ['Daniel', 'Nico', 'Youssef', 'Cédric'];
    return result;
  }

  Future<void> startCall({required String peerId}) =>
      _meetingRepository.startCall(peerId: peerId);
}
