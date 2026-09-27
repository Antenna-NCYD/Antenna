import 'package:antenna/data/service/messages_service.dart';
import 'package:antenna/domain/models/chat_message.dart';

class MessagesRepository {
  MessagesRepository(this._messagesService);

  final MessagesService _messagesService;

  Future<List<ChatMessage>> getMessages(String conversationId) {
    return _messagesService.getMessages(conversationId);
  }

  Future<ChatMessage> sendMessage({
    required String conversationId,
    required String senderId,
    required String receiverId,
    required String content,
  }) {
    return _messagesService.sendMessage(
      conversationId: conversationId,
      senderId: senderId,
      receiverId: receiverId,
      content: content,
    );
  }
}
