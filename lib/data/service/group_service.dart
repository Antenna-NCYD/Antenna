import 'package:antenna/data/service/messages_service.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/chat_message.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../rust/api/antenna_domain_command.dart';

sealed class MessageDestination {
  const MessageDestination();
}

class GroupDestination extends MessageDestination {
  const GroupDestination({required this.chatId});
  final String chatId;
}

class DirectDestination extends MessageDestination {
  const DirectDestination({required this.peerId});
  final String peerId;
}

class Conversation {
  const Conversation({required this.id, required this.destination, required this.name});
  final String id;
  final String name;
  final MessageDestination destination;
}

abstract interface class MessageSender<T extends MessageDestination> {
  Future<void> send(T destination, ChatMessage message);
}

class DirectMessageSender implements MessageSender<DirectDestination> {
  DirectMessageSender(this._networkService);
  final NetworkService _networkService;

  @override
  Future<void> send(DirectDestination destination, ChatMessage message) async {
    await _networkService.send(
      AntennaDomainCommand.sendDirectMessage(
        peerId: destination.peerId,
        messageId: message.id,
        content: message.content,
      ),
    );
  }
}

class GroupMessageSender implements MessageSender<GroupDestination> {
  GroupMessageSender(this._networkService, this._messagesService);
  final NetworkService _networkService;
  final MessagesService _messagesService;

  @override
  Future<void> send(GroupDestination destination, ChatMessage message) async {
    await _networkService.send(
      SendGroupChatMessageCommand(chatId: destination.chatId, content: message.content),
    );
  }
}

class MessageDispatcher {
  MessageDispatcher(this._groupMessageSender, this._directMessageSender);
  final GroupMessageSender _groupMessageSender;
  final DirectMessageSender _directMessageSender;

  Future<void> send(Conversation conversation, ChatMessage message) async {
    return switch(conversation.destination) {
      DirectDestination destination => _directMessageSender.send(destination, message),
      GroupDestination destination => _groupMessageSender.send(destination, message),
    };
  }
}