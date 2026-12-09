import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../data/repositories/contacts_repository.dart';
import '../../../../data/repositories/conversation_repository.dart';
import '../../../../data/repositories/messages_repository.dart';
import '../../../../data/rust/api/model/peer_connection_status.dart';
import '../../../../domain/models/contact.dart';
import '../../../../domain/models/conversation.dart';
import '../../../../domain/models/conversation_preview.dart';
import '../../messaging/view_models/messages_view_model.dart';

class ConversationsViewModel {
  ConversationsViewModel(
    this._conversationRepository,
    this._contactsRepository,
    this._messagesRepository,
    this._localPeerId,
  ) {
    _connectionStatusSubscription = _contactsRepository
        .contactsConnectionStatuses
        .listen(_onConnectionStatusChanged);
  }

  final ConversationRepository _conversationRepository;
  final ContactsRepository _contactsRepository;
  final MessagesRepository _messagesRepository;
  final String _localPeerId;

  late final StreamSubscription<(String, PeerConnectionStatus)>
  _connectionStatusSubscription;

  final Map<String, ValueNotifier<PeerConnectionStatus>> _connectionStatuses =
      {};

  late final Stream<List<ConversationPreview>> previews =
      _conversationRepository.watchPreviews();

  late final Stream<int> totalUnread = previews.map(
    (previews) =>
        previews.fold(0, (total, preview) => total + preview.unreadCount),
  );

  /// Null for groups: only a private conversation has a peer to follow.
  ValueListenable<PeerConnectionStatus>? statusOf(Conversation conversation) {
    if (!conversation.isPrivate) return null;

    final peerId = conversation.destinationId;
    return _connectionStatuses.putIfAbsent(
      peerId,
      () => ValueNotifier(_contactsRepository.getConnectionStatus(peerId)),
    );
  }

  void _onConnectionStatusChanged((String, PeerConnectionStatus) update) {
    final (peerId, status) = update;
    _connectionStatuses[peerId]?.value = status;
  }

  Future<List<Contact>> getContacts() => _contactsRepository.getContacts();

  Future<void> createGroup(String name, Set<String> peerIds) =>
      _conversationRepository.createGroup(name, peerIds);

  Future<void> inviteToGroup(Conversation group, Set<String> peerIds) =>
      _conversationRepository.inviteToGroup(
        peerIds,
        group.id,
        group.name ?? '',
      );

  Future<void> leave(Conversation conversation) =>
      _conversationRepository.leave(conversation);

  MessagesViewModel openMessages(Conversation conversation) =>
      MessagesViewModel(_messagesRepository, conversation, _localPeerId);

  void dispose() {
    _connectionStatusSubscription.cancel();
    for (final notifier in _connectionStatuses.values) {
      notifier.dispose();
    }
    _connectionStatuses.clear();
  }
}
