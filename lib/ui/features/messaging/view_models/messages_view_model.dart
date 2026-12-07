import '../../../../data/repositories/messages_repository.dart';
import '../../../../domain/models/conversation.dart';
import '../../../../domain/models/message.dart';

class MessagesViewModel {
  MessagesViewModel(this._repository, this.conversation, this.currentUserId);
  final MessagesRepository _repository;
  final Conversation conversation;
  final String currentUserId;

  late final Stream<List<Message>> messages = _repository.watchMessages(
    conversation.id,
  );
  Future<void> send(String text) =>
      _repository.sendMessage(conversation: conversation, content: text);

  Future<void> markAsRead() =>
      _repository.markConversationAsRead(conversation.id);
}
