import 'conversation.dart';
import 'last_message.dart';

class ConversationPreview {
  const ConversationPreview({
    required this.conversation,
    required this.unreadCount,
    this.lastMessage,
  });

  final Conversation conversation;
  final int unreadCount;
  final LastMessage? lastMessage;
}
