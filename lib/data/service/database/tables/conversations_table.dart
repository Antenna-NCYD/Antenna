import 'package:drift/drift.dart';

import '../../../../domain/models/conversation.dart';
import '../../group_service.dart';

@UseRowClass(Conversation)
class Conversations extends Table {

  TextColumn get id => text()();

  TextColumn get type => textEnum<ConversationType>()();

  TextColumn get destinationId => text()();

  TextColumn get name => text().nullable()();

  DateTimeColumn get lastMessageAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [ {type, destinationId}];

}