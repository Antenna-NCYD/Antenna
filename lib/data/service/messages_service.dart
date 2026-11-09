// import 'package:antenna/domain/models/chat_message.dart';
// import 'package:ulid/ulid.dart';
//
// class MessagesService {
//   final List<Message> _messages = [];
//
//   Future<List<Message>> getMessages(String conversationId) async {
//     return messagesFor(conversationId);
//   }
//
//   Future<Message> sendMessage({
//     required String conversationId,
//     required String senderId,
//     required String receiverId,
//     required String content,
//   }) async {
//     final cleanedContent = content.trim();
//
//     if (cleanedContent.isEmpty) {
//       throw ArgumentError('Message cannot be empty!!!!');
//     }
//
//     final message = Message(
//       id: Ulid().toBase32(),
//       conversationId: conversationId,
//       senderId: senderId,
//       content: cleanedContent,
//       sentAt: DateTime.now(),
//       isRead: false, status: null,
//     );
//
//     _messages.add(message);
//     return message;
//   }
//
//   List<Message> messagesFor(String conversationId) {
//     return List<Message>.unmodifiable(
//       _messages.where((message) => message.conversationId == conversationId),
//     );
//   }
//
//   bool addReceivedMessage(Message message) {
//     final alreadyExists = _messages.any(
//       (existing) =>
//           existing.id == message.id && existing.senderId == message.senderId,
//     );
//
//     if (alreadyExists) {
//       return false;
//     }
//
//     _messages.add(message);
//     return true;
//   }
// }
