import 'package:flutter/foundation.dart';
import 'package:antenna/data/model/discovered_peer.dart';
import 'package:antenna/data/repositories/discovery_repository.dart';

import '../../../../data/repositories/group_repository.dart';
import '../../../../domain/models/group_chat.dart';

class DiscoveryViewModel extends ChangeNotifier {
  final DiscoveryRepository _discoveryRepository;
  final GroupRepository _groupRepository;

  DiscoveryViewModel(this._discoveryRepository, this._groupRepository) {
    _discoveryRepository.addListener(notifyListeners);
    _groupRepository.addListener(notifyListeners);
  }

  @override
  void dispose() {
    _discoveryRepository.removeListener(notifyListeners);
    _groupRepository.removeListener(notifyListeners);
    super.dispose();
  }

  List<DiscoveredPeer> get peers => _discoveryRepository.discoveredPeers;

  Future<List<GroupChat>> getGroups() async {
    final result = await _groupRepository.getGroups();
    return result;
  }

  Future<void> inviteToGroupChat({
    required String chatID,
    required String peerID,
  }) => _groupRepository.inviteToGroupChat(chatID, {peerID});

  Future<void> createGroup({required String peerID}) =>
      _groupRepository.createGroup({peerID});
}
