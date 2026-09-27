import 'package:antenna/domain/models/chat_message.dart';
import 'package:ulid/ulid.dart';

class MessagesService {
  final List<ChatMessage> _messages = [];

  Future<List<ChatMessage>> getMessages(String conversationId) async {
    return _messages.where((m) => m.conversationId == conversationId).toList();
  }

  Future<ChatMessage> sendMessage({
    required String conversationId,
    required String senderId,
    required String receiverId,
    required String content,
  }) async {
    final cleanedContent = content.trim();

    if (cleanedContent.isEmpty) {
      throw ArgumentError('Message cannot be empty!!!!');
    }

    final message = ChatMessage(
      id: Ulid().toBase32(),
      conversationId: conversationId,
      senderId: senderId,
      receiverId: receiverId,
      content: cleanedContent,
      sentAt: DateTime.now(),
      isRead: false,
    );

    _messages.add(message);
    return message;
  }
}
