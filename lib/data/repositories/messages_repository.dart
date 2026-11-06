import 'package:antenna/data/service/group_service.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/data/service/messages_service.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:antenna/domain/models/chat_message.dart';
import 'package:antenna/domain/models/direct_conversation.dart';

class MessagesRepository extends ChangeNotifier {
  MessagesRepository(
    this._messagesService,
    this._networkService,
    this._profileRepository,
    this._messageDispatcher
  ) {
    _networkService.on<DirectMessageReceivedEvent>(
      _handleDirectMessageReceived,
    );
  }
  final MessagesService _messagesService;
  final NetworkService _networkService;
  final ProfileRepository _profileRepository;
  final MessageDispatcher _messageDispatcher;

  final Logger _logger = Logger('antenna.messages.repository');

  bool _disposed = false;

  Future<List<ChatMessage>> getMessages(String conversationId) {
    return _messagesService.getMessages(conversationId);
  }

  List<ChatMessage> messagesFor(String conversationId) {
    return _messagesService.messagesFor(conversationId);
  }

  Future<ChatMessage> sendMessage({
    required Conversation conversation,
    required String senderId,
    required String content,
  }) async {
    final message = _messagesService.createMessage(
      conversationId: conversation.id,
      senderId: senderId,
      content: content,
    );

    _logger.fine(
      ''
      'Direct message command submitted: '
      //'messageId=${message.id}, peerId=${message.receiverId}',
    );

    if (!_disposed) {
      notifyListeners();
    }

    await _messageDispatcher.send(conversation, message);
    return message;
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

      final message = ChatMessage(
        id: event.messageId,
        conversationId: directConversationId(profile.peerId, event.peerId),
        senderId: event.peerId,
        receiverId: "",
        content: event.content,
        sentAt: DateTime.now(), //reception time
        isRead: false,
      );

    final added = _messagesService.addReceivedMessage(message);

    if (!added) {
      _logger.fine(
        'Duplicate direct message ignored: messageId=${event.messageId}',
      );
      return;
    }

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
