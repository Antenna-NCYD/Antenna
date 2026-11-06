import 'package:antenna/data/service/database/app_database.dart';
import 'package:antenna/data/service/group_service.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/data/service/messages_service.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:antenna/domain/models/chat_message.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/conversation.dart';

class MessagesRepository extends ChangeNotifier {
  MessagesRepository(
    this._messagesService,
    this._networkService,
    this._profileRepository,
    this._messageDispatcher,
    this._db,
  ) {
    _networkService.on<DirectMessageReceivedEvent>(
      _handleDirectMessageReceived,
    );
  }
  final MessagesService _messagesService;
  final NetworkService _networkService;
  final ProfileRepository _profileRepository;
  final MessageDispatcher _messageDispatcher;
  final AppDatabase _db;
  late List<Message> _messages;

  final Logger _logger = Logger('antenna.messages.repository');

  bool _disposed = false;

  Future<void> fetchConversationMessages(String conversationId) async {
    final rows = await (_db.select(_db.messages)
      ..where((m) => m.conversationId.equals(conversationId)))
        .get();

    _messages = rows.map((row) => row.toDomain()).toList();
  }

  Future<List<Message>> getConversationMessage() async {
    return _messages;
  }

  List<ChatMessage> messagesFor(String conversationId) {
    return _messagesService.messagesFor(conversationId);
  }

  Future<void> sendMessage({
    required Conversation conversation,
    required String senderId,
    required String content,
  }) async {

    _logger.fine(
      'Direct message command submitted: ${content}'
    );

    if (!_disposed) {
      notifyListeners();
    }
    Message messageToSend = Message(
        id: Uuid().v4(config: V4Options(null, CryptoRNG())),
        content: content,
        conversationId: conversation.id,
    );

    await _db.managers.messages.create(
          (message) => message(
            id: messageToSend.id,
            conversationId: messageToSend.conversationId,
            senderId: senderId,
            content: messageToSend.content,
            sentAt: DateTime.now(),
            status: MessageStatus.sending,
          ),
    );

    await _messageDispatcher.send(conversation, messageToSend);
  }

  Future<void> _handleDirectMessageReceived(
    DirectMessageReceivedEvent event,
  ) async {
    final profile = await _profileRepository.getProfile();

    if (_disposed) {
      return;
    }

    if (profile == null || profile.peerId.isEmpty) {
      _logger.warning(
        'Cannot store incoming direct message: local profile unavailable',
      );
      return;
    }

    await _db.managers.messages.create(
          (message) => message(
              id: event.messageId,
              conversationId: event., // faudra modifier dde quoi du côté de rust
              senderId: event.peerId,
              content: event.content,
              sentAt: event., // idem
              status: MessageStatus.received,
            ),
          ),
      mode: InsertMode.insertOrReplace
    );

    _logger.fine(
      'Incoming direct message stored in memory: '
      'messageId=${event.messageId}, peerId=${event.peerId}',
    );

    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
