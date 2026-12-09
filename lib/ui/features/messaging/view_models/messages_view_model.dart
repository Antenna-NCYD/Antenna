import '../../../../data/repositories/messages_repository.dart';
import '../../../../domain/models/conversation.dart';
import '../../../../domain/models/message_with_sender.dart';
import '../../../../utils/date_time_extensions.dart';
import 'message_bubbles.dart';

class MessagesViewModel {
  MessagesViewModel(this._repository, this.conversation, this.currentUserId);

  static const int maxMessageLength = 10000;

  final MessagesRepository _repository;
  final Conversation conversation;
  final String currentUserId;

  late final Stream<List<MessageBubbles>> bubbles = _repository
      .watchMessages(conversation.id)
      .map(_groupIntoBubbles);

  String get conversationName => conversation.displayName;

  List<MessageBubbles> _groupIntoBubbles(List<MessageWithSender> newestFirst) {
    final bubbles = <MessageBubbles>[];

    for (final entry in newestFirst.reversed) {
      final message = entry.message;
      final previous = bubbles.lastOrNull;

      if (previous != null && previous.accepts(message)) {
        previous.messages.add(message);
      } else {
        bubbles.add(
          MessageBubbles(
            first: message,
            senderName: _senderName(entry),
            isMine: message.senderId == currentUserId,
            startsDay:
                previous == null ||
                !previous.messages.first.sentAt.isSameDayAs(message.sentAt),
          ),
        );
      }
    }
    return bubbles.reversed.toList();
  }

  String? _senderName(MessageWithSender entry) {
    final senderId = entry.message.senderId;
    if (senderId == currentUserId) return null;
    if (conversation.isPrivate) return conversationName;
    return entry.senderName;
  }

  Future<void> send(String text) =>
      _repository.sendMessage(conversation: conversation, content: text);

  Future<void> open() {
    _repository.setOpenConversation(conversation.id);
    return _repository.markConversationAsRead(conversation.id);
  }

  void close() => _repository.closeConversation(conversation.id);
}
