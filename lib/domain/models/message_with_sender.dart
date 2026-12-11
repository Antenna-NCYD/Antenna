import 'message.dart';

class MessageWithSender {
  const MessageWithSender(this.message, {this.senderName});

  final Message message;

  /// The sender's contact name, null when the sender is not a contact.
  final String? senderName;
}
