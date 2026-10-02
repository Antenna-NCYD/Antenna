import 'package:drift/drift.dart';

import '../../../../domain/models/profile.dart';

@UseRowClass(Profile, generateInsertable: true)
class Profiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get displayName => text()();
  TextColumn get peerId => text().unique()();
}
