import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/data/service/database/app_database.dart';
import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:drift/drift.dart' show InsertMode;
import 'package:antenna/domain/models/group_chat.dart';
import 'package:flutter/cupertino.dart';
import 'package:logging/logging.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../../domain/models/chat_message.dart';
import '../mappers/group_chat_mapper.dart';
import '../service/messages_service.dart';
import '../service/network_service.dart';

class GroupRepository extends ChangeNotifier {
  GroupRepository(this._db, this._networkService, this._messagesService, this._profileRepository) {
    _networkService.on<GroupChatJoinedEvent>(_handleAddedToGroup);
    _networkService.on<GroupChatMessageReceivedEvent>(_handleMessageReceived);
  }

  final Logger _logger = Logger('antenna.group.repository');
  final NetworkService _networkService;
  final MessagesService _messagesService;
  final ProfileRepository _profileRepository;
  late List<GroupChat> _groups = [];
  final AppDatabase _db;

  Future<void> _handleAddedToGroup(GroupChatJoinedEvent event) async {
    await _db.managers.groupChats.create(
      (groupChat) => groupChat(chatId: event.chatId, name: event.name),
      mode: InsertMode.insertOrReplace,
    );
    notifyListeners();
  }

  Future<void> _handleMessageReceived(GroupChatMessageReceivedEvent event) async {
    try {
      final profile = await _profileRepository.getProfile();

      if (profile == null || profile.peerId.isEmpty) {
        _logger.warning(
          'Cannot store incoming group message: local profile unavailable',
        );
        return;
      }

      final message = ChatMessage(
        id: event.messageId,
        conversationId: event.chatId,
        senderId: event.peerId,
        receiverId: "",
        content: event.content,
        sentAt: DateTime.now(), //reception time
        isRead: false,
      );

      final added = _messagesService.addReceivedMessage(message);

      if (!added) {
        _logger.fine(
          'Duplicate group message ignored: messageId=${event.messageId}',
        );
        return;
      }

      _logger.fine(
        'Incoming group message stored in memory: '
            'messageId=${event.messageId}, peerId=${event.peerId}',
      );

      notifyListeners();
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to store incoming group message',
        error,
        stackTrace,
      );
    }
  }

  Future<void> createGroup(Set<String> peerIds, String groupName) async {
    final chatID = Uuid().v4(
      config: V4Options(null, CryptoRNG()),
    ); // on utilise v4 parce que c'est un crypto random

    await _networkService.send(
      CreateGroupChatCommand(
        chatId: chatID,
        peerIds: peerIds,
        chatName: groupName,
      ),
    );

    await _db.managers.groupChats.create(
      (groupChat) => groupChat(chatId: chatID, name: groupName),
    );
    notifyListeners();
  }

  Future<void> publishMessage(String chatID, String content) async {
    final profile = await _profileRepository.getProfile();


    await _networkService.send(
      SendGroupChatMessageCommand(chatId: chatID, content: content),
    );

    _logger.fine('Group message command submitted');
  }

  Future<void> inviteToGroupChat(
    String chatID,
    Set<String> peerIds,
    String groupName,
  ) async {
    return _networkService.send(
      InviteToGroupChatCommand(
        chatId: chatID,
        peerIds: peerIds,
        chatName: groupName,
      ),
    );
  }

  Future<void> quitGroupChat(String chatID) async {
    await _networkService.send(QuitGroupChatCommand(chatId: chatID));

    await _db.managers.groupChats
        .filter((groupChat) => groupChat.chatId.equals(chatID))
        .delete();

    notifyListeners();
  }

  Future<void> subToGroup(String chatID) async {
    await _networkService.send(SubToTopicCommand(chatId: chatID));
  }

  Future<List<GroupChat>> getGroups() async {
    return _groups;
  }

  Future<void> fetchGroups() async {
    final rows = await _db.managers.groupChats.get();

    _groups = rows.map((row) => row.toDomain()).toList();
  }
}
