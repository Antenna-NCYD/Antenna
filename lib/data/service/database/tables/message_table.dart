import 'package:drift/drift.dart';

import '../../../../domain/models/chat_message.dart';
import '../../group_service.dart';
import 'conversations_table.dart';

@UseRowClass(ChatMessage)
@TableIndex(name: 'idx_messages_conversation_sent', columns: {#conversationId, #sentAt})
class Messages extends Table {
  TextColumn get id => text()();

  TextColumn get conversationId => text().references(Conversations, #id, onDelete: KeyAction.cascade)();

  TextColumn get senderId => text()();

  TextColumn get content => text()();

  DateTimeColumn get sentAt => dateTime()();

  TextColumn get status => textEnum<MessageStatus>()();

  BoolColumn get isRead => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id, senderId};
}
