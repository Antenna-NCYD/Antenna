import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/data/rust/api/antenna_domain_command.dart';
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
  ) {
    // Écouter au niveau de l'application aussi, pas uniquement dans l'écran.
    _networkService.on<DirectMessageReceivedEvent>(
      this,
      _handleDirectMessageReceived,
    );
  }
  final MessagesService _messagesService;
  final NetworkService _networkService;
  final ProfileRepository _profileRepository;

  final Logger _logger = Logger('antenna.messages.repository');

  bool _disposed = false;

  Future<List<ChatMessage>> getMessages(String conversationId) {
    return _messagesService.getMessages(conversationId);
  }

  List<ChatMessage> messagesFor(String conversationId) {
    return _messagesService.messagesFor(conversationId);
  }

  Future<ChatMessage> sendMessage({
    required String conversationId,
    required String senderId,
    required String receiverId,
    required String content,
  }) async {
    final message = await _messagesService.sendMessage(
      conversationId: conversationId,
      senderId: senderId,
      receiverId: receiverId,
      content: content,
    );

    await _networkService.send(
      AntennaDomainCommand.sendDirectMessage(
        peerId: message.receiverId,
        messageId: message.id,
        content: message.content,
      ),
    );

    _logger.fine(
      ''
      'Direct message command submitted: '
      'messageId=${message.id}, peerId=${message.receiverId}',
    );

    if (!_disposed) {
      notifyListeners();
    }

    return message;
  }

  Future<void> _handleDirectMessageReceived(
    DirectMessageReceivedEvent event,
  ) async {
    try {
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
        receiverId: profile.peerId,
        content: event.content,
        sentAt:
            DateTime.now(), //contient donc pour le moment l'heure de réception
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
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to store incoming direct message',
        error,
        stackTrace,
      );
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _networkService.off(this);
    super.dispose();
  }
}
