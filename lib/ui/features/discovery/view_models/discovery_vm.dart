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
    await _groupRepository.fetchGroups();
    final result = await _groupRepository.getGroups();
    return result;
  }

  Future<void> inviteToGroupChat({
    required String chatID,
    required String peerID,
    required String groupName,
  }) => _groupRepository.inviteToGroupChat(chatID, {peerID}, groupName);

  Future<void> createGroup({required String peerID, required String name}) =>
      _groupRepository.createGroup({peerID}, name);
}
