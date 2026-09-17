import 'package:drift/drift.dart';

import '../../../../domain/models/example_entry.dart';

@UseRowClass(ExampleEntry)
class ExampleEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get value => text()();
  TextColumn get note => text().nullable()();
}
