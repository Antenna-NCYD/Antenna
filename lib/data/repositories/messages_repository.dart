import 'package:antenna/data/rust/api/antenna_domain_command.dart';
import 'package:antenna/data/service/messages_service.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/chat_message.dart';
import 'package:logging/logging.dart';

class MessagesRepository {
  MessagesRepository(this._messagesService, this._networkService);

  final MessagesService _messagesService;
  final NetworkService _networkService;

  final Logger _logger = Logger('antenna.messages.repository');

  Future<List<ChatMessage>> getMessages(String conversationId) {
    return _messagesService.getMessages(conversationId);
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

    return message;
  }
}
