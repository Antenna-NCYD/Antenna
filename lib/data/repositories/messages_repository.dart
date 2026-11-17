import 'dart:async';

import 'package:antenna/data/repositories/conversation_repository.dart';
import 'package:antenna/data/rust/api/model/peer_connection_status.dart';
import 'package:antenna/data/service/database/app_database.dart';
import 'package:drift/drift.dart';
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:logging/logging.dart';
import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:antenna/domain/models/message.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/conversation.dart';
import '../service/message_dispatcher.dart';

class MessagesRepository {
  MessagesRepository(
    this._networkService,
    this._profileRepository,
    this._conversationRepository,
    this._messageDispatcher,
    this._db,
  ) {
    _networkService.on<PrivateMessageReceivedEvent>(_onPrivateMessageReceived);
    _networkService.on<GroupMessageReceivedEvent>(_onGroupMessageReceived);
    _networkService.on<PrivateMessageAcknowledgedEvent>(
      _onPrivateMessageAcknowledged,
    );
    _networkService.on<PrivateMessageFailedEvent>(_onPrivateMessageFailed);
    _networkService.on<PeerConnectionStatusChangedEvent>(
      _onPeerConnectionStatusChanged,
    );
    unawaited(_failInterruptedMessages());
  }
  final NetworkService _networkService;
  final ProfileRepository _profileRepository;
  final ConversationRepository _conversationRepository;
  final MessageDispatcher _messageDispatcher;
  final AppDatabase _db;

  final Logger _logger = Logger('antenna.messages.repository');

  Stream<List<Message>> watchMessages(String conversationId) => _db
      .managers
      .messages
      .filter((m) => m.conversationId.id.equals(conversationId))
      .orderBy((m) => m.sentAt.desc())
      .watch();

  Future<void> sendMessage({
    required Conversation conversation,
    required String content,
  }) async {
    final text = content.trim();

    if (text.isEmpty) return;

    final profile = await _profileRepository.getProfile();
    if (profile == null || profile.peerId.isEmpty) {
      throw StateError('Local profile unavailable');
    }

    final message = Message(
      id: Uuid().v4(config: V4Options(null, CryptoRNG())),
      conversationId: conversation.id,
      senderId: profile.peerId,
      content: text,
      sentAt: DateTime.now(),
      status: MessageStatus.sending,
      isRead: true,
    );

    await _db.managers.messages.create(
      (m) => m(
        id: message.id,
        conversationId: message.conversationId,
        senderId: message.senderId,
        content: message.content,
        sentAt: message.sentAt,
        status: message.status,
        isRead: Value(true),
      ),
    );

    _logger.fine('Direct message command submitted: $content');

    await _dispatch(conversation, message);
  }

  Future<void> retry(Conversation conversation, Message message) async {
    await _markSending(message.id);
    await _dispatch(conversation, message);
  }

  Future<void> _dispatch(Conversation conversation, Message message) async {
    try {
      await _messageDispatcher.send(conversation, message);
      if (conversation.type == ConversationType.group) {
        await _markSent(message.id);
      }
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to send message ${message.id}',
        error,
        stackTrace,
      );
      await _markFailed(message.id);
    }
  }

  Future<void> _markSending(String messageId) => _db.managers.messages
      .filter(
        (m) => m.id.equals(messageId) & m.status.equals(MessageStatus.failed),
      )
      .update((m) => m(status: Value(MessageStatus.sending)));

  Future<void> _markSent(String messageId) => _db.managers.messages
      .filter(
        (m) =>
            m.id.equals(messageId) &
            (m.status.equals(MessageStatus.sending) |
                m.status.equals(MessageStatus.failed)),
      )
      .update((m) => m(status: Value(MessageStatus.sent)));

  Future<void> _markFailed(String messageId) => _db.managers.messages
      .filter(
        (m) => m.id.equals(messageId) & m.status.equals(MessageStatus.sending),
      )
      .update((m) => m(status: Value(MessageStatus.failed)));

  Future<void> _failInterruptedMessages() => _db.managers.messages
      .filter((m) => m.status.equals(MessageStatus.sending))
      .update((m) => m(status: Value(MessageStatus.failed)));

  Future<void> _onPrivateMessageAcknowledged(
    PrivateMessageAcknowledgedEvent event,
  ) => _markSent(event.messageId);

  Future<void> _onPrivateMessageFailed(PrivateMessageFailedEvent event) =>
      _markFailed(event.messageId);

  Future<void> _onPeerConnectionStatusChanged(
    PeerConnectionStatusChangedEvent event,
  ) async {
    if (event.status != PeerConnectionStatus.direct &&
        event.status != PeerConnectionStatus.relayed) {
      return;
    }
    try {
      await _retryFailedMessages(event.peerId);
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to retry messages for ${event.peerId}',
        error,
        stackTrace,
      );
    }
  }

  Future<void> _retryFailedMessages(String peerId) async {
    final profile = await _profileRepository.getProfile();
    if (profile == null) return;

    final conversation = await _db.managers.conversations
        .filter(
          (c) =>
              c.type.equals(ConversationType.private) &
              c.destinationId.equals(peerId),
        )
        .getSingleOrNull();
    if (conversation == null) return;

    final failedMessages = await _db.managers.messages
        .filter(
          (m) =>
              m.conversationId.id.equals(conversation.id) &
              m.senderId.equals(profile.peerId) &
              m.status.equals(MessageStatus.failed),
        )
        .orderBy((m) => m.sentAt.asc())
        .get();
    for (final message in failedMessages) {
      await retry(conversation, message);
    }
  }

  Future<void> _onPrivateMessageReceived(
    PrivateMessageReceivedEvent event,
  ) async {
    try {
      final conversation = await _conversationRepository.createPrivate(
        event.peerId,
      );
      await _saveReceivedMessage(
        conversationId: conversation.id,
        messageId: event.messageId,
        senderId: event.peerId,
        content: event.content,
        sentAt: event.sentAt,
      );
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to handle private message ${event.messageId}',
        error,
        stackTrace,
      );
    }
  }

  Future<void> _onGroupMessageReceived(GroupMessageReceivedEvent event) async {
    try {
      await _saveReceivedMessage(
        conversationId: event.conversationId,
        messageId: event.messageId,
        senderId: event.peerId,
        content: event.content,
        sentAt: event.sentAt,
      );
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to handle group message ${event.messageId}',
        error,
        stackTrace,
      );
    }
  }

  Future<void> _saveReceivedMessage({
    required String conversationId,
    required String messageId,
    required String senderId,
    required String content,
    required PlatformInt64 sentAt,
  }) async {
    await _db.managers.messages.create(
      (message) => message(
        id: messageId,
        conversationId: conversationId,
        senderId: senderId,
        content: content,
        sentAt: DateTime.fromMillisecondsSinceEpoch(sentAt),
        status: MessageStatus.received,
      ),
      mode: InsertMode.insertOrIgnore,
    );

    _logger.fine(
      'Incoming direct message stored in memory: '
      'messageId=$messageId, peerId=$senderId',
    );
  }
}
