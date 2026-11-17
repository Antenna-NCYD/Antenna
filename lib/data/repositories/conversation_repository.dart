import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:drift/drift.dart';
import 'package:logging/logging.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../../domain/models/antenna_events.g.dart';
import '../../domain/models/conversation.dart';
import '../service/database/app_database.dart';
import '../service/network_service.dart';

class ConversationRepository {
  /// Repository for group and one on one conversations
  ConversationRepository(
    this._db,
    this._networkService,
    this._profileRepository,
  ) {
    _networkService.on<GroupJoinedEvent>(_onGroupJoined);
    _networkService.on<ProfileAcquiredEvent>(_onProfileAcquired);
  }

  final AppDatabase _db;
  final NetworkService _networkService;
  final Logger _logger = Logger('antenna.conversation.repository');
  final ProfileRepository _profileRepository;

  Selectable<Conversation> _sortedByLastMessage() {
    final lastSentAt = _db.messages.sentAt.max();
    final query =
        _db.select(_db.conversations).join([
            leftOuterJoin(
              _db.messages,
              _db.messages.conversationId.equalsExp(_db.conversations.id),
            ),
          ])
          ..addColumns([lastSentAt])
          ..groupBy([_db.conversations.id])
          ..orderBy([
            OrderingTerm(
              expression: lastSentAt,
              mode: OrderingMode.desc,
              nulls: NullsOrder.first,
            ),
          ]);
    return query.map((row) => row.readTable(_db.conversations));
  }

  Future<List<Conversation>> getAll() =>
      _db.managers.conversations.orderBy((c) => c.lastMessageAt.desc()).get();
  Stream<List<Conversation>> watchAll() => _sortedByLastMessage().watch();

  Future<Conversation?> getById(String id) => _db.managers.conversations
      .filter((c) => c.id.equals(id))
      .getSingleOrNull();

  Future<Conversation> createPrivate(String peerId) async {
    final localProfile = await _profileRepository.getProfile();
    if (localProfile == null || localProfile.peerId.isEmpty) {
      throw StateError(
        'Cannot open a private conversation: local profile unavailable',
      );
    }

    final contact = await _db.managers.contacts
        .filter((c) => c.peerId.equals(peerId))
        .getSingleOrNull();

    return _getOrCreate(
      id: newUuidV5FromPeerIds(peerId, localProfile.peerId),
      type: ConversationType.private,
      destinationId: peerId,
      name: contact?.displayName,
    );
  }

  Future<Conversation?> createGroup(String name, Set<String> peerIds) async {
    final conversationId = newUuidV4();

    await _networkService.send(
      CreateGroupCommand(
        conversationId: conversationId,
        peerIds: peerIds,
        name: name,
      ),
    );

    return _getOrCreate(
      id: conversationId,
      type: ConversationType.group,
      destinationId: conversationId,
      name: name,
    );
  }

  Future<void> delete(String id) =>
      _db.managers.conversations.filter((c) => c.id.equals(id)).delete();

  Future<void> _onGroupJoined(GroupJoinedEvent event) async {
    try {
      final conversation = await _getOrCreate(
        id: event.conversationId,
        type: ConversationType.group,
        destinationId: event.conversationId,
        name: event.name,
      );
      if (conversation.name != event.name) {
        await _db.managers.conversations
            .filter((c) => c.id.equals(conversation.id))
            .update((o) => o(name: Value(event.name)));
      }
    } catch (error, stackTrace) {
      _logger.warning('Failed to store joined group', error, stackTrace);
    }
  }

  Future<void> _onProfileAcquired(ProfileAcquiredEvent event) async {
    final displayName = event.profile.displayName;
    try {
      await _db.managers.contacts
          .filter((c) => c.peerId.equals(event.peerId))
          .update((c) => c(displayName: Value(displayName)));
      await _db.managers.conversations
          .filter(
            (c) =>
                c.type.equals(ConversationType.private) &
                c.destinationId.equals(event.peerId),
          )
          .update((c) => c(name: Value(displayName)));
    } catch (error, stackTrace) {
      _logger.warning('Failed to store peer profile name', error, stackTrace);
    }
  }

  Future<void> inviteToGroup(
    Set<String> peerIds,
    String conversationId,
    String groupName,
  ) async {
    try {
      return await _networkService.send(
        InviteToGroupCommand(
          peerIds: peerIds,
          conversationId: conversationId,
          name: groupName,
        ),
      );
    } catch (error, stackTrace) {
      _logger.warning('Failed to invite to group', error, stackTrace);
    }
  }

  Future<void> quitGroup(Conversation conversation) async {
    try {
      if (conversation.type == ConversationType.group) {
        await _networkService.send(
          QuitGroupCommand(conversationId: conversation.id),
        );
      }
    } catch (error, stackTrace) {
      _logger.warning('Failed to quit group', error, stackTrace);
    } finally {
      await _db.managers.conversations
          .filter((c) => c.id.equals(conversation.id))
          .delete();
    }
  }

  Future<void> subscribeToGroups() async {
    final groups = await _db.managers.conversations
        .filter((c) => c.type.equals(ConversationType.group))
        .get();
    for (final group in groups) {
      await _networkService.send(SubToTopicCommand(conversationId: group.id));
    }
  }

  Future<Conversation> _getOrCreate({
    required String id,
    required ConversationType type,
    required String destinationId,
    String? name,
  }) async {
    await _db.managers.conversations.create(
      (c) => c(
        id: id,
        type: type,
        destinationId: destinationId,
        name: Value(name),
      ),
      mode: InsertMode.insertOrIgnore,
    );

    return _db.managers.conversations
        .filter(
          (c) => c.type.equals(type) & c.destinationId.equals(destinationId),
        )
        .getSingle();
  }

  String newUuidV4() => Uuid().v4(config: V4Options(null, CryptoRNG()));

  /// Todo - Use this as a static function in its own class
  String newUuidV5FromPeerIds(String peerA, String peerB) {
    final peers = [peerA, peerB]..sort();
    return const Uuid().v5(
      Namespace.url.value,
      'antenna:private:${peers[0]}:${peers[1]}',
    );
  }
}
