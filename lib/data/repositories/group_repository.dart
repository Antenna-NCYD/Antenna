import 'package:antenna/data/service/database/app_database.dart';
import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:antenna/domain/models/group_chat.dart';
import 'package:flutter/cupertino.dart';
import 'package:logging/logging.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../mappers/group_chat_mapper.dart';
import '../service/network_service.dart';

class GroupRepository extends ChangeNotifier {
  GroupRepository(this._db, this._networkService) {
    _networkService.on<GroupChatJoinedEvent>(this, _handleAddedToGroup);
    _networkService.on<GroupChatMessageReceivedEvent>(
      this,
      _handleMessageReceived,
    );
  }

  final Logger _logger = Logger('antenna.group.repository');
  final NetworkService _networkService;
  late List<GroupChat> _groups = [];
  final AppDatabase _db;

  Future<void> _handleAddedToGroup(GroupChatJoinedEvent event) async {
    await _db.managers.groupChats.create(
      (groupChat) => groupChat(chatId: event.chatId, name: event.name),
    );
    notifyListeners();
  }

  void _handleMessageReceived(GroupChatMessageReceivedEvent event) {
    _logger.warning("Nico, voici ton message: ${event.content}");
    notifyListeners();
  }

  Future<void> createGroup(Set<String> peerIds, String groupName) async {
    final chatID = Uuid().v4(
      config: V4Options(null, CryptoRNG()),
    ); // on utilise v4 parce que c'est un crypto random

    await _db.managers.groupChats.create(
      (groupChat) => groupChat(chatId: chatID, name: groupName),
    );

    return _networkService.send(
      CreateGroupChatCommand(
        chatId: chatID,
        peerIds: peerIds,
        chatName: groupName,
      ),
    );
  }

  Future<void> publishMessage(String chatID, String messageContent) async {
    return _networkService.send(
      SendGroupChatMessageCommand(chatId: chatID, content: messageContent),
    );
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
    await _networkService.send(
      QuitGroupChatCommand(
        chatId: chatID,
      ),
    );

    await _db.managers.groupChats.filter(
          (groupChat) => groupChat.chatId.equals(chatID),
    ).delete();

    notifyListeners();
  }

  Future<void> subToGroup(String chatID) async {
    await _networkService.send(
      SubToTopicCommand(
        chatId: chatID,
      ),
    );
  }

  Future<List<GroupChat>> getGroups() async {
    return _groups;
  }

  Future<void> fetchGroups() async {
    final rows = await _db.managers.groupChats.get();

    _groups = rows.map((row) => row.toDomain()).toList();
  }

  @override
  void dispose() {
    super.dispose();
    return _networkService.off(this);
  }
}
