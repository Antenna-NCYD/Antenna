import 'package:antenna/domain/models/antenna_events.g.dart';
import 'package:antenna/domain/models/group_chat.dart';
import 'package:flutter/cupertino.dart';
import 'package:logger/logger.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../service/network_service.dart';

class GroupRepository extends ChangeNotifier {
  final Logger _logger = Logger();
  final NetworkService _networkService;
  final List<GroupChat> _groups = [];

  GroupRepository(this._networkService) {
    _networkService.on<GroupChatJoinedEvent>(this, _handleAddedToGroup);
    _networkService.on<GroupChatMessageReceivedEvent>(
      this,
      _handleMessageReceived,
    );
  }

  void _handleAddedToGroup(GroupChatJoinedEvent event) {
    addToGroups(chatID: event.chatId);
    notifyListeners();
  }

  void _handleMessageReceived(GroupChatMessageReceivedEvent event) {
    _logger.w("Nico, voici ton message: ${event.content}");
    notifyListeners();
  }

  Future<void> createGroup(Set<String> peerIds) async {
    final chatID = Uuid().v4(
      config: V4Options(null, CryptoRNG()),
    ); // on utilise v4 parce que c'est un crypto random
    addToGroups(chatID: chatID);
    return _networkService.send(
      CreateGroupChatCommand(chatId: chatID, peerIds: peerIds),
    );
  }

  Future<void> publishMessage(String chatID, String messageContent) async {
    return _networkService.send(
      SendGroupChatMessageCommand(chatId: chatID, content: messageContent),
    );
  }

  Future<void> inviteToGroupChat(String chatID, Set<String> peerIds) async {
    return _networkService.send(
        InviteToGroupChatCommand(chatId: chatID, peerIds: peerIds),
    );
  }

  Future<List<GroupChat>> getGroups() async {
    return _groups;
  }

  Future<void> addToGroups({required String chatID}) async {
    final groupChat = GroupChat(chatID: chatID);
    _groups.add(groupChat);
  }

  @override
  void dispose() {
    super.dispose();
    return _networkService.off(this);
  }
}
