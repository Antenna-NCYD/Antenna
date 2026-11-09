import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/data/service/messages_service.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/chat_message.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../../domain/models/conversation.dart';
import '../rust/api/antenna_domain_command.dart';

enum ConversationType { private, group }
enum MessageStatus { sending, sent, failed, received }

abstract interface class MessageSender<T extends MessageDestination> {
  Future<void> send(T destination, Message message);
}

class PrivateMessageSender implements MessageSender<PrivateDestination> {
  PrivateMessageSender(this._networkService);
  final NetworkService _networkService;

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
  MessageDispatcher(this._groupMessageSender, this._directMessageSender);
  final GroupMessageSender _groupMessageSender;
  final PrivateMessageSender _directMessageSender;

  Future<void> send(Conversation conversation, Message message) async {
    return switch(conversation.destination) {
      PrivateDestination destination => _directMessageSender.send(destination, message),
      GroupDestination destination => _groupMessageSender.send(destination, message),
    };
  }
}