import 'package:drift/drift.dart';
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:logging/logging.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/antenna_events.g.dart';
import '../../domain/models/conversation.dart';
import '../../domain/models/message.dart';
import '../../domain/models/message_with_sender.dart';
import '../service/database/app_database.dart';
import '../service/message_dispatcher.dart';
import '../service/network_service.dart';
import 'profile_repository.dart';

class MessagesRepository {
  MessagesRepository(
    this._networkService,
    this._profileRepository,
    this._messageDispatcher,
    this._db,
  ) {
    _networkService.on<PrivateMessageReceivedEvent>(_onPrivateMessageReceived);
    _networkService.on<GroupMessageReceivedEvent>(_onGroupMessageReceived);
  }
  final NetworkService _networkService;
  final ProfileRepository _profileRepository;
  final MessageDispatcher _messageDispatcher;
  final AppDatabase _db;

  final Logger _logger = Logger('antenna.messages.repository');

  final Map<String, int> _openCounts = {};

  void setOpenConversation(String conversationId) =>
      _openCounts.update(conversationId, (n) => n + 1, ifAbsent: () => 1);

  void closeConversation(String conversationId) {
    final remaining = (_openCounts[conversationId] ?? 1) - 1;
    if (remaining <= 0) {
      _openCounts.remove(conversationId);
    } else {
      _openCounts[conversationId] = remaining;
    }
  }

  /// Newest first.
  Stream<List<MessageWithSender>> watchMessages(String conversationId) {
    final query =
        _db.select(_db.messages).join([
            leftOuterJoin(
              _db.contacts,
              _db.contacts.peerId.equalsExp(_db.messages.senderId),
            ),
          ])
          ..where(_db.messages.conversationId.equals(conversationId))
          ..orderBy([OrderingTerm.desc(_db.messages.sentAt)]);

    return query.watch().map(
      (rows) => [
        for (final row in rows)
          MessageWithSender(
            row.readTable(_db.messages),
            senderName: row.readTableOrNull(_db.contacts)?.displayName,
          ),
      ],
    );
  }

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

    try {
      await _messageDispatcher.send(conversation, message);
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to send message ${message.id}',
        error,
        stackTrace,
      );
    }
  }

  Future<void> _onPrivateMessageReceived(
    PrivateMessageReceivedEvent event,
  ) async {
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
        isRead: Value(_openCounts.containsKey(conversationId)),
      ),
      mode: InsertMode.insertOrIgnore,
    );

    _logger.fine(
      'Incoming direct message stored in memory: '
      'messageId=$messageId, peerId=$senderId',
    );
  }

  Future<void> markConversationAsRead(String conversationId) {
    final unreadInConversation = _db.update(_db.messages)
      ..where(
        (m) => m.conversationId.equals(conversationId) & m.isRead.equals(false),
      );

    return unreadInConversation.write(MessagesCompanion(isRead: Value(true)));
  }
}
