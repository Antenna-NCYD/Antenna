import 'package:drift/drift.dart';

import '../../../../domain/models/contact.dart';

@DataClassName('ContactRow')
class Contacts extends Table {
  TextColumn get peerId => text()();
  TextColumn get displayName => text()();

  @override
  Set<Column> get primaryKey => {peerId};
}