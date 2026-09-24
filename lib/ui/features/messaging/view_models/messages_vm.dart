import 'package:flutter/foundation.dart';

import 'package:antenna/data/repositories/messages_repository.dart';
import 'package:antenna/domain/models/chat_message.dart';

class MessagesViewModel extends ChangeNotifier {
  final MessagesRepository messagesRepository;

  MessagesViewModel({
    required this.messagesRepository,
    required this.conversationId,
    required this.currentUserId,
    required this.receiverId,
    required this.contactName,
  });

  //final MessagesRepository _messagesRepository;

  final String conversationId;
  final String currentUserId;
  final String receiverId;
  final String contactName;

  List<ChatMessage> _messages = [];

  bool _isLoading = false; //indique si les msgs sont actuellement en chargement

  List<ChatMessage> get messages => _messages;

  bool get isLoading => _isLoading;

  Future<void> loadMessages() async {
    _isLoading = true;
    notifyListeners();

    _messages = await messagesRepository.getMessages(conversationId);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> sendMessage(String userMessage) async {
    await messagesRepository.sendMessage(
      conversationId: conversationId,
      senderId: currentUserId,
      receiverId: receiverId,
      content: userMessage,
    );

    await loadMessages();
  }
}
