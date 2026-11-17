import 'package:antenna/data/repositories/conversation_repository.dart';
import 'package:antenna/data/repositories/messages_repository.dart';
import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/data/rust/api/antenna_config.dart';
import 'package:antenna/data/rust/api/antenna_domain_event.dart';
import 'package:antenna/data/rust/api/model/peer_connection_status.dart';
import 'package:antenna/data/rust/api/model/peer_profile.dart';
import 'package:antenna/data/service/database/app_database.dart';
import 'package:antenna/data/service/message_dispatcher.dart';
import 'package:antenna/domain/models/conversation.dart';
import 'package:antenna/domain/models/message.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_network_service.dart';

const localPeerId = 'local-peer';
const remotePeerId = 'remote-peer';
const localName = 'Local';
const remoteName = 'Remote';
const groupName = 'Friends';
const messageText = 'hello';
const receivedMessageId = 'received-message';
const receivedMessageText = 'hi there';
const receivedMessageSentAt = 1700000000000;
const pollInterval = Duration(milliseconds: 20);
const pollAttempts = 100;

void main() {
  late AppDatabase database;
  late FakeNetworkService network;
  late ProfileRepository profiles;
  late ConversationRepository conversations;

  MessagesRepository createMessagesRepository() => MessagesRepository(
    network,
    profiles,
    conversations,
    MessageDispatcher(
      PrivateMessageSender(network),
      GroupMessageSender(network),
    ),
    database,
  );

  Future<Message> onlyMessage() async =>
      (await database.managers.messages.get()).single;

  Future<void> waitForStatus(MessageStatus expected) async {
    for (var attempt = 0; attempt < pollAttempts; attempt++) {
      final messages = await database.managers.messages.get();
      if (messages.isNotEmpty && messages.first.status == expected) return;
      await Future<void>.delayed(pollInterval);
    }
    fail('message never reached $expected');
  }

  Future<void> sendPrivateMessage(MessagesRepository repository) async {
    final conversation = await conversations.createPrivate(remotePeerId);
    await repository.sendMessage(
      conversation: conversation,
      content: messageText,
    );
  }

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    await database.managers.profiles.create(
      (profile) => profile(displayName: localName, peerId: localPeerId),
    );
    network = FakeNetworkService();
    profiles = ProfileRepository(database, const AntennaConfig(appDataDir: ''));
    conversations = ConversationRepository(database, network, profiles);
  });

  tearDown(() => database.close());

  test('private message is sent once the peer acknowledges it', () async {
    final repository = createMessagesRepository();
    await sendPrivateMessage(repository);
    expect((await onlyMessage()).status, MessageStatus.sending);

    network.emit(
      AntennaDomainEvent.privateMessageAcknowledged(
        peerId: remotePeerId,
        messageId: (await onlyMessage()).id,
      ),
    );

    await waitForStatus(MessageStatus.sent);
  });

  test('private message fails when the delivery fails', () async {
    final repository = createMessagesRepository();
    await sendPrivateMessage(repository);

    network.emit(
      AntennaDomainEvent.privateMessageFailed(
        peerId: remotePeerId,
        messageId: (await onlyMessage()).id,
      ),
    );

    await waitForStatus(MessageStatus.failed);
  });

  test('a late failure does not override an acknowledgement', () async {
    final repository = createMessagesRepository();
    await sendPrivateMessage(repository);
    final messageId = (await onlyMessage()).id;

    network.emit(
      AntennaDomainEvent.privateMessageAcknowledged(
        peerId: remotePeerId,
        messageId: messageId,
      ),
    );
    await waitForStatus(MessageStatus.sent);
    network.emit(
      AntennaDomainEvent.privateMessageFailed(
        peerId: remotePeerId,
        messageId: messageId,
      ),
    );
    await Future<void>.delayed(pollInterval * 5);

    expect((await onlyMessage()).status, MessageStatus.sent);
  });

  test('failed messages are sent again when the peer connects', () async {
    final repository = createMessagesRepository();
    await sendPrivateMessage(repository);
    network.emit(
      AntennaDomainEvent.privateMessageFailed(
        peerId: remotePeerId,
        messageId: (await onlyMessage()).id,
      ),
    );
    await waitForStatus(MessageStatus.failed);
    expect(network.privateMessagesSent, 1);

    network.emit(
      const AntennaDomainEvent.peerConnectionStatusChanged(
        peerId: remotePeerId,
        status: PeerConnectionStatus.direct,
      ),
    );

    await waitForStatus(MessageStatus.sending);
    expect(network.privateMessagesSent, 2);
  });

  test('messages are not sent again when the peer goes offline', () async {
    final repository = createMessagesRepository();
    await sendPrivateMessage(repository);
    network.emit(
      AntennaDomainEvent.privateMessageFailed(
        peerId: remotePeerId,
        messageId: (await onlyMessage()).id,
      ),
    );
    await waitForStatus(MessageStatus.failed);

    network.emit(
      const AntennaDomainEvent.peerConnectionStatusChanged(
        peerId: remotePeerId,
        status: PeerConnectionStatus.offline,
      ),
    );
    await Future<void>.delayed(pollInterval * 5);

    expect((await onlyMessage()).status, MessageStatus.failed);
    expect(network.privateMessagesSent, 1);
  });

  test('messages interrupted by a restart are failed', () async {
    final conversation = await conversations.createPrivate(remotePeerId);
    await database.managers.messages.create(
      (message) => message(
        id: receivedMessageId,
        conversationId: conversation.id,
        senderId: localPeerId,
        content: messageText,
        sentAt: DateTime.now(),
        status: MessageStatus.sending,
      ),
    );

    createMessagesRepository();

    await waitForStatus(MessageStatus.failed);
  });

  test('group message is sent when the command succeeds', () async {
    final repository = createMessagesRepository();
    final group = await conversations.createGroup(groupName, {remotePeerId});

    await repository.sendMessage(conversation: group!, content: messageText);

    expect((await onlyMessage()).status, MessageStatus.sent);
  });

  test('group message fails when the command fails', () async {
    final repository = createMessagesRepository();
    final group = await conversations.createGroup(groupName, {remotePeerId});
    network.sendError = StateError('no subscribed peer');

    await repository.sendMessage(conversation: group!, content: messageText);

    expect((await onlyMessage()).status, MessageStatus.failed);
  });

  test('failed message can be sent again by hand', () async {
    final repository = createMessagesRepository();
    final group = await conversations.createGroup(groupName, {remotePeerId});
    network.sendError = StateError('no subscribed peer');
    await repository.sendMessage(conversation: group!, content: messageText);
    network.sendError = null;

    await repository.retry(group, await onlyMessage());

    expect((await onlyMessage()).status, MessageStatus.sent);
  });

  test('private message from an unknown peer opens its conversation', () async {
    createMessagesRepository();
    final conversationId = (await conversations.createPrivate(remotePeerId)).id;
    await conversations.delete(conversationId);

    network.emit(
      const AntennaDomainEvent.privateMessageReceived(
        conversationId: 'ignored-by-receiver',
        messageId: receivedMessageId,
        peerId: remotePeerId,
        content: receivedMessageText,
        sentAt: receivedMessageSentAt,
      ),
    );

    for (var attempt = 0; attempt < pollAttempts; attempt++) {
      if ((await database.managers.messages.get()).isNotEmpty) break;
      await Future<void>.delayed(pollInterval);
    }
    final conversation = (await conversations.getAll()).single;
    expect(conversation.type, ConversationType.private);
    expect(conversation.destinationId, remotePeerId);
    expect((await onlyMessage()).conversationId, conversation.id);
  });

  test('profile of a peer names its contact and conversation', () async {
    final conversation = await conversations.createPrivate(remotePeerId);
    await database.managers.contacts.create(
      (contact) => contact(displayName: remotePeerId, peerId: remotePeerId),
      mode: InsertMode.insertOrReplace,
    );

    network.emit(
      const AntennaDomainEvent.profileAcquired(
        peerId: remotePeerId,
        profile: PeerProfile(displayName: remoteName),
      ),
    );

    for (var attempt = 0; attempt < pollAttempts; attempt++) {
      final stored = await conversations.getById(conversation.id);
      if (stored?.name == remoteName) break;
      await Future<void>.delayed(pollInterval);
    }
    expect((await conversations.getById(conversation.id))?.name, remoteName);
    expect(
      (await database.managers.contacts.get()).single.displayName,
      remoteName,
    );
  });
}
