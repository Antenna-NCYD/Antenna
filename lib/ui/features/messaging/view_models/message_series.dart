import '../../../../domain/models/message.dart';
import '../../../../utils/date_time_extensions.dart';

/// Consecutive messages from one sender on one day, oldest first.
class MessageSeries {
  MessageSeries({
    required Message first,
    required this.senderName,
    required this.isMine,
    required this.startsDay,
  }) : messages = [first];

  final String? senderName;
  final bool isMine;

  /// Whether a date separator is displayed above this series.
  final bool startsDay;
  final List<Message> messages;

  String get senderId => messages.first.senderId;

  bool accepts(Message message) =>
      message.senderId == senderId &&
      message.sentAt.isSameDayAs(messages.first.sentAt);
}
