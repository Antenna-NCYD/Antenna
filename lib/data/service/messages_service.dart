import 'dart:math';
import 'package:antenna/domain/models/chat_message.dart';


class MessagesService {
  final List<ChatMessage> _messages = [];

  final Random _random = Random();

  Future<List<ChatMessage>> getMessages(String conversationId) async {
    return _messages.where((m) => m.conversationId == conversationId).toList();
  }

  Future<void> sendMessage({
    required String conversationId,
    required String senderId,
    required String receiverId,
    required String content,
  }) async {
    final cleanedContent = content.trim();

    if (cleanedContent.isEmpty) {
      return;
    }

    final message = ChatMessage(
      id: 10000 + _random.nextInt(80000),
      conversationId: conversationId,
      senderId: senderId,
      receiverId: receiverId,
      content: cleanedContent,
      sentAt: DateTime.now(),
      isRead: false,
    );

    _messages.add(message);
  }
}
