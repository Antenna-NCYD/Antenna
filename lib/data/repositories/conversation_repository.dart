import 'package:drift/drift.dart';
import 'package:logging/logging.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../../domain/models/antenna_events.g.dart';
import '../../domain/models/conversation.dart';
import '../../domain/models/conversation_preview.dart';
import '../../domain/models/last_message.dart';
import '../../domain/models/message.dart';
import '../service/database/app_database.dart';
import '../service/network_service.dart';
import 'contacts_repository.dart';
import 'profile_repository.dart';

class ConversationRepository {
  /// Repository for group and one on one conversations
  ConversationRepository(
    this._db,
    this._networkService,
    this._profileRepository,
    this._contactsRepository,
  ) {
    _networkService.on<GroupJoinedEvent>(_onGroupJoined);
  }

  final AppDatabase _db;
  final NetworkService _networkService;
  final Logger _logger = Logger('antenna.conversation.repository');
  final ProfileRepository _profileRepository;
  final ContactsRepository _contactsRepository;

  /// Every conversation with its last message and unread count, most
  /// recently active first (conversations without messages come first).
  Stream<List<ConversationPreview>> watchPreviews() {
    final lastSentAt = _db.messages.sentAt.max();
    final unreadCount = _db.messages.id.count(
      filter:
          _db.messages.isRead.equals(false) &
          _db.messages.status.equalsValue(MessageStatus.received),
    );

    // With a single max(), SQLite gives every other message column the value
    // of the row holding that max: `content` is the last message's content.
    final query =
        _db.select(_db.conversations).join([
            leftOuterJoin(
              _db.messages,
              _db.messages.conversationId.equalsExp(_db.conversations.id),
            ),
          ])
          ..addColumns([lastSentAt, unreadCount, _db.messages.content])
          ..groupBy([_db.conversations.id])
          ..orderBy([OrderingTerm.desc(lastSentAt, nulls: NullsOrder.first)]);

    return query.watch().map(
      (rows) => [
        for (final row in rows)
          ConversationPreview(
            conversation: row.readTable(_db.conversations),
            unreadCount: row.read(unreadCount) ?? 0,
            lastMessage: _lastMessageOf(row, lastSentAt),
          ),
      ],
    );
  }

  LastMessage? _lastMessageOf(TypedResult row, Expression<DateTime> sentAt) {
    final lastSentAt = row.read(sentAt);
    final content = row.read(_db.messages.content);
    if (lastSentAt == null || content == null) return null;

    return LastMessage(content: content, sentAt: lastSentAt);
  }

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

  /// Leaves a group, or removes a contact for a private conversation.
  Future<void> leave(Conversation conversation) async {
    if (conversation.isGroup) await _quitGroupOnNetwork(conversation);

    await _db.transaction(() async {
      await delete(conversation.id);
      if (conversation.isPrivate) {
        await _contactsRepository.removeContact(conversation.destinationId);
      }
    });
  }

  /// The conversation is removed locally even when the network is down.
  Future<void> _quitGroupOnNetwork(Conversation group) async {
    try {
      await _networkService.send(QuitGroupCommand(conversationId: group.id));
    } catch (error, stackTrace) {
      _logger.warning('Failed to quit group', error, stackTrace);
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
