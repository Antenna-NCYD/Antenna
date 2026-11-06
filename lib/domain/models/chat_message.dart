//Modèle de maessage qui est utilisé au niveau de la viewModel
import '../../data/service/group_service.dart';

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.content,
    required this.sentAt,
    required this.status,
    required this.isRead,
  });

  final String id;
  final String conversationId;
  final String senderId;
  final String content;
  final DateTime sentAt;
  final MessageStatus status;
  final bool isRead;
}
