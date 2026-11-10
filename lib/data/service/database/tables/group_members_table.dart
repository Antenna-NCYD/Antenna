/*import 'package:antenna/data/service/database/tables/group_chats_table.dart';
import 'package:drift/drift.dart';

@DataClassName('GroupMemberRow')
class GroupMembers extends Table {
  TextColumn get chatId =>
      text().references(GroupChats, #chatId, onDelete: KeyAction.cascade)();

  TextColumn get peerId => text()();

  @override
  Set<Column> get primaryKey => {chatId, peerId};
}*/
