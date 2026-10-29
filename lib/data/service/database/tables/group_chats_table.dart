import 'package:drift/drift.dart';

@DataClassName('GroupChatRow')
class GroupChats extends Table {
  TextColumn get chatId => text()();

  TextColumn get name => text()();

  @override
  Set<Column> get primaryKey => { chatId };
}
