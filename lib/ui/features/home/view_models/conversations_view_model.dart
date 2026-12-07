import 'dart:async';

import 'package:antenna/data/rust/api/model/peer_connection_status.dart';
import 'package:flutter/foundation.dart';

import '../../../../data/repositories/contacts_repository.dart';
import '../../../../data/repositories/conversation_repository.dart';
import '../../../../domain/models/contact.dart';
import '../../../../domain/models/conversation.dart';

class ConversationsViewModel {
  ConversationsViewModel(
    this._conversationRepository,
    this._contactsRepository,
  ) {
    _connectionStatusSubscription = _contactsRepository
        .contactsConnectionStatuses
        .listen(_onConnectionStatusChanged);
    _contactsRepository.fetchContacts().then(
      (_) => _refreshConnectionStatuses(),
    );
  }

  final ConversationRepository _conversationRepository;
  final ContactsRepository _contactsRepository;

  late final StreamSubscription<(String, PeerConnectionStatus)>
  _connectionStatusSubscription;

  final Map<String, ValueNotifier<PeerConnectionStatus>> _connectionStatuses =
      {};

  late final Stream<List<Conversation>> _conversations = _conversationRepository
      .watchAll();
  Stream<List<Conversation>> watchConversations() => _conversations;

  ValueListenable<PeerConnectionStatus>? watchConnectionStatus(
    Conversation conversation,
  ) {
    if (conversation.type != ConversationType.private) {
      return null;
    }

    final peerId = conversation.destinationId;
    return _connectionStatuses.putIfAbsent(
      peerId,
      () => ValueNotifier(_currentStatusOf(peerId)),
    );
  }

  PeerConnectionStatus _currentStatusOf(String peerId) =>
      _contactsRepository.getConnectionStatus(peerId) ??
      PeerConnectionStatus.offline;

  void _onConnectionStatusChanged((String, PeerConnectionStatus) update) {
    final (peerId, status) = update;
    _connectionStatuses[peerId]?.value = status;
  }

  void _refreshConnectionStatuses() {
    for (final MapEntry(key: peerId, value: notifier)
        in _connectionStatuses.entries) {
      notifier.value = _currentStatusOf(peerId);
    }
  }

  Future<List<Contact>> getContacts() async {
    await _contactsRepository.fetchContacts();
    return _contactsRepository.getContacts();
  }

  Future<void> createGroup(String name, Set<String> peerIds) =>
      _conversationRepository.createGroup(name, peerIds);

  Future<void> inviteToGroup(Conversation group, Set<String> peerIds) =>
      _conversationRepository.inviteToGroup(
        peerIds,
        group.id,
        group.name ?? '',
      );

  Future<void> leave(Conversation conversation) =>
      _conversationRepository.quitGroup(conversation);

  late final Stream<Map<String, int>> _unreadCounts = _conversationRepository
      .watchUnreadCounts();
  Stream<Map<String, int>> watchUnreadCounts() => _unreadCounts;

  void dispose() {
    _connectionStatusSubscription.cancel();
    for (final notifier in _connectionStatuses.values) {
      notifier.dispose();
    }
    _connectionStatuses.clear();
  }
}
