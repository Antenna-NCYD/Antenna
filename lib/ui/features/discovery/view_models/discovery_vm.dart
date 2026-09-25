import 'package:flutter/foundation.dart';
import 'package:antenna/data/repositories/discovery_repository.dart';
import 'package:antenna/data/repositories/meeting_repository.dart';

class DiscoveryViewModel extends ChangeNotifier {
  final DiscoveryRepository _discoveryRepository;
  final MeetingRepository _meetingRepository;

  DiscoveryViewModel(this._discoveryRepository, this._meetingRepository) {
    _discoveryRepository.addListener(notifyListeners);
  }

  @override
  void dispose() {
    _discoveryRepository.removeListener(notifyListeners);
    super.dispose();
  }

  List<String> get users =>
      _discoveryRepository.discoveredPeers
          .map((peer) => peer.name)
          .toList();

  Future<void> startCall({required String peerId}) =>
      _meetingRepository.startCall(peerId: peerId);
}
