import 'package:flutter/foundation.dart';
import 'package:similarity/similarity.dart';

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

  static const int longQueryLength = 6;
  static const int maxErrorsLongQuery = 2;
  static const int maxErrorsShortQuery = 1;
  static final RegExp _whitespace = RegExp(r'\s+');

  String _searchQuery = '';

  List<DiscoveredPeer> get peers =>
      _discoveryRepository.discoveredPeers
          .where((peer) => _matchesSearch(peer.label))
          .toList()
        ..sort(
          (a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()),
        );

  Stream<Set<String>> get contactIds => _contactsRepository
      .watchDisplayNames()
      .map((names) => names.keys.toSet());

  void search(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  bool _matchesSearch(String label) {
    final query = _searchQuery.toLowerCase().trim();
    if (query.isEmpty) return true;

    final name = label.toLowerCase().trim();
    if (name.contains(query)) return true;

    final maxErrors = query.length >= longQueryLength
        ? maxErrorsLongQuery
        : maxErrorsShortQuery;

    return name
        .split(_whitespace)
        .any((word) => dLStringDistance(word, query) <= maxErrors);
  }

  Future<void> addContact(DiscoveredPeer peer) async {
    await _contactsRepository.addToContacts(
      peer.peerId,
      peer.label,
      peer.connectionStatus,
    );
    await _conversationRepository.createPrivate(peer.peerId);
  }

  @override
  void dispose() {
    _discoveryRepository.removeListener(notifyListeners);
    super.dispose();
  }
}
