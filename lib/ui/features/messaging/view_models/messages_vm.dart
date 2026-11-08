import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

import 'package:antenna/data/repositories/messages_repository.dart';
import 'package:antenna/domain/models/chat_message.dart';

class MessagesViewModel extends ChangeNotifier {
  final MessagesRepository messagesRepository;
  final Logger _logger = Logger('antenna.messages');

  MessagesViewModel({
    required this.messagesRepository,
    required this.conversationId,
    required this.currentUserId,
    required this.receiverId,
    required this.contactName,
  }) {
    messagesRepository.addListener(_onMessagesChanged);
  }

  final String conversationId;
  final String currentUserId;
  final String receiverId;
  final String contactName;

  List<ChatMessage> _messages = const [];

  bool _isLoading = false;
  bool _isSending = false;
  bool _disposed = false;

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;
  bool get isSending => _isSending;

  void _onMessagesChanged() {
    if (_disposed) {
      return;
    }

    _messages = messagesRepository.messagesFor(conversationId);
    notifyListeners();
  }

  Future<void> loadMessages() async {
    _isLoading = true;
    notifyListeners();

    _messages = messagesRepository.messagesFor(conversationId);

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> sendMessage(String userMessage) async {
    if (_isSending) {
      return false;
    }

    _isSending = true;
    notifyListeners();

    try {
      await messagesRepository.sendMessage(
        conversationId: conversationId,
        senderId: currentUserId,
        receiverId: receiverId,
        content: userMessage,
      );

      return true;
    } on Exception catch (error) {
      _logger.warning('Failed to send message', error);
      return false;
    } finally {
      _isSending = false;

      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    messagesRepository.removeListener(_onMessagesChanged);
    super.dispose();
  }
}
