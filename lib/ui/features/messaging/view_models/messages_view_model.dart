import '../../../../data/repositories/messages_repository.dart';
import '../../../../domain/models/conversation.dart';
import '../../../../domain/models/message_with_sender.dart';
import '../../../../utils/date_time_extensions.dart';
import 'message_series.dart';

class MessagesViewModel {
  MessagesViewModel(this._repository, this.conversation, this.currentUserId);

  static const int maxMessageLength = 10000;

  final MessagesRepository _repository;
  final Conversation conversation;
  final String currentUserId;

  /// Newest series first, as the list is displayed reversed.
  late final Stream<List<MessageSeries>> series = _repository
      .watchMessages(conversation.id)
      .map(_groupIntoSeries);

  String get conversationName => conversation.displayName;

  List<MessageSeries> _groupIntoSeries(List<MessageWithSender> newestFirst) {
    final series = <MessageSeries>[];

    for (final entry in newestFirst.reversed) {
      final message = entry.message;
      final previous = series.lastOrNull;

      if (previous != null && previous.accepts(message)) {
        previous.messages.add(message);
      } else {
        series.add(
          MessageSeries(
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
    return series.reversed.toList();
  }

  String? _senderName(MessageWithSender entry) {
    final senderId = entry.message.senderId;
    if (senderId == currentUserId) return null;
    if (conversation.isPrivate) return conversationName;
    return entry.senderName;
  }

  Future<void> send(String text) =>
      _repository.sendMessage(conversation: conversation, content: text);

  Future<void> markAsRead() =>
      _repository.markConversationAsRead(conversation.id);
}
