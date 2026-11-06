import 'package:drift/drift.dart';
import 'package:logging/logging.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../../domain/models/antenna_events.g.dart';
import '../../domain/models/conversation.dart';
import '../service/database/app_database.dart';
import '../service/group_service.dart';
import '../service/network_service.dart';

class ConversationRepository {
  ConversationRepository(this._db, this._networkService){
    _networkService.on<GroupChatJoinedEvent>(_onGroupJoined);
  }

  final AppDatabase _db;
  final NetworkService _networkService;
  final Logger _logger = Logger('antenna.conversation.repository');


  Future<List<Conversation>> getAll() => _db.managers.conversations.orderBy((c) => c.lastMessageAt.desc()).get();

  Future<Conversation?> getById(String id) => _db.managers.conversations.filter((c) => c.id.equals(id)).getSingleOrNull();

  Future<Conversation?> createPrivate(String peerId) => _getOrCreate(id: newUuidV4(),type:ConversationType.private,destinationId: peerId);

  Future<Conversation?> createGroup(String name, Set<String> peerIds) async {
    final topicId = newUuidV4();
    
    await _networkService.send(CreateGroupChatCommand(chatId: topicId, peerIds: peerIds, chatName: name));
    
    return _getOrCreate(id: topicId, type: ConversationType.group, destinationId: topicId, name: name);
  }

  Future<void> delete(String id) => _db.managers.conversations.filter((c) => c.id.equals(id)).delete();

  Future<void> _onGroupJoined(GroupChatJoinedEvent event) async {
    try{
      final conversation =  await _getOrCreate(id: event.chatId, type: ConversationType.group, destinationId: event.chatId, name: event.name);
      if (conversation != null && conversation.title != event.name){
        await _db.managers.conversations.filter((c) => c.id.equals(conversation.id)).update((o) => o(name: Value(event.name)));
      }
    } catch (error, stackTrace) {
      _logger.warning('Failed to store joined group', error, stackTrace);
    }
  }

  Future<Conversation?> _getOrCreate({required String id, required ConversationType type, required String destinationId, String? name }) async {
    _db.managers.conversations.create((c) => c(id: id, type: type, destinationId: destinationId, name: Value(name)), mode: InsertMode.insertOrIgnore);

    return _db.managers.conversations.filter((c) => c.type.equals(type) & c.destinationId.equals(destinationId)).getSingleOrNull();
  }

  String newUuidV4() => Uuid().v4(config: V4Options(null, CryptoRNG()));
}
