import 'package:drift/drift.dart';
import 'package:antenna/domain/models/chat_message.dart';

@UseRowClass(ChatMessage)
class Messages extends Table {
  TextColumn get id => text()();

  TextColumn get conversationId => text()();

  TextColumn get senderId => text()();

  TextColumn get receiverId => text()();

  TextColumn get content => text()();

  DateTimeColumn get sentAt => dateTime()();

  BoolColumn get isRead => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
