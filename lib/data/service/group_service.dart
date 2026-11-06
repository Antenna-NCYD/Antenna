import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/data/service/messages_service.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/chat_message.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../../domain/models/conversation.dart';
import '../rust/api/antenna_domain_command.dart';

enum ConversationType { private, group }
enum MessageStatus { sending, sent, failed, received }

class Message {
  const Message({required this.id, required this.conversationId, required this.content});
  final String id;
  final String conversationId;
  final String content;
}

abstract interface class MessageSender<T extends MessageDestination> {
  Future<void> send(T destination, Message message);
}

class DirectMessageSender implements MessageSender<PrivateDestination> {
  DirectMessageSender(this._networkService, this._messagesService, this._profileRepository);
  final NetworkService _networkService;
  final MessagesService _messagesService;
  final ProfileRepository _profileRepository;

  @override
  Future<void> send(PrivateDestination destination, Message message) async {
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
  Future<void> send(GroupDestination destination, Message message) async {
    await _networkService.send(
      SendGroupChatMessageCommand(chatId: destination.topicId, content: message.content),
    );
  }
}

class MessageDispatcher {
  MessageDispatcher(this._groupMessageSender, this._directMessageSender);
  final GroupMessageSender _groupMessageSender;
  final DirectMessageSender _directMessageSender;

  Future<void> send(Conversation conversation, Message message) async {
    return switch(conversation.destination) {
      PrivateDestination destination => _directMessageSender.send(destination, message),
      GroupDestination destination => _groupMessageSender.send(destination, message),
    };
  }
}