import 'package:flutter/foundation.dart';

import '../../../../data/model/discovered_peer.dart';
import '../../../../data/repositories/contacts_repository.dart';
import '../../../../data/repositories/conversation_repository.dart';
import '../../../../data/repositories/discovery_repository.dart';

class DiscoveryViewModel extends ChangeNotifier {
  DiscoveryViewModel(
    this._discoveryRepository,
    this._conversationRepository,
    this._contactsRepository,
  ) {
    _discoveryRepository.addListener(notifyListeners);
  }

  final DiscoveryRepository _discoveryRepository;
  final ConversationRepository _conversationRepository;
  final ContactsRepository _contactsRepository;

  List<DiscoveredPeer> get peers => _discoveryRepository.discoveredPeers;

  Future<void> addContact({
    required String peerId,
    required String name,
  }) async {
    await _contactsRepository.addToContacts(peerId, name);
    await _conversationRepository.createPrivate(peerId);
  }

  @override
  void dispose() {
    _discoveryRepository.removeListener(notifyListeners);
    super.dispose();
  }
}
