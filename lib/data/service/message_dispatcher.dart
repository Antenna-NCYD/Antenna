import '../../domain/models/antenna_commands.g.dart';
import '../../domain/models/message.dart';
import '../../domain/models/conversation.dart';
import 'network_service.dart';

abstract interface class MessageSender<T extends MessageDestination> {
  Future<void> send(T destination, Message message);
}

class PrivateMessageSender implements MessageSender<PrivateDestination> {
  PrivateMessageSender(this._networkService);
  final NetworkService _networkService;

  /// Triggers Rust command to send a private message to an individual peer
  @override
  Future<void> send(PrivateDestination destination, Message message) async {
    await _networkService.send(
      SendPrivateMessageCommand(
        peerId: destination.peerId,
        conversationId: message.conversationId,
        messageId: message.id,
        content: message.content,
        sentAt: message.sentAt.millisecondsSinceEpoch,
      ),
    );
  }
}

class GroupMessageSender implements MessageSender<GroupDestination> {
  GroupMessageSender(this._networkService);
  final NetworkService _networkService;

  /// Triggers Rust command to publish a message in a shared topic. conversationId being the topic_id in Rust.
  @override
  Future<void> send(GroupDestination destination, Message message) async {
    await _networkService.send(
      SendGroupMessageCommand(
        conversationId: message.conversationId,
        content: message.content,
        sentAt: message.sentAt.millisecondsSinceEpoch,
      ),
    );
  }
}

class MessageDispatcher {
  MessageDispatcher(this._directMessageSender, this._groupMessageSender);
  final PrivateMessageSender _directMessageSender;
  final GroupMessageSender _groupMessageSender;

  Future<void> send(Conversation conversation, Message message) async {
    return switch (conversation.destination) {
      PrivateDestination destination => _directMessageSender.send(
        destination,
        message,
      ),
      GroupDestination destination => _groupMessageSender.send(
        destination,
        message,
      ),
    };
  }
}
