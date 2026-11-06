import 'package:antenna/data/repositories/group_repository.dart';
import 'package:antenna/data/service/group_service.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

import 'package:antenna/data/repositories/messages_repository.dart';
import 'package:antenna/domain/models/chat_message.dart';

class MessagesViewModel extends ChangeNotifier {
  final MessagesRepository messagesRepository;
  final Logger _logger = Logger('antenna.messages');

  MessagesViewModel({
    required this.messagesRepository,
    required this.conversation,
    required this.currentUserId,
  }) {
    messagesRepository.addListener(_onMessagesChanged);
  }

  final Conversation conversation;
  final String currentUserId;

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

    _messages = messagesRepository.messagesFor(conversation.id);
    notifyListeners();
  }

  Future<void> loadMessages() async {
    _isLoading = true;
    notifyListeners();

    _messages = messagesRepository.messagesFor(conversation.id);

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
          conversation: conversation,
          senderId: currentUserId,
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
