import '../../domain/models/example_entry.dart';
import '../service/database/app_database.dart';

class ExampleRepository {
  ExampleRepository(this._db);

  final AppDatabase _db;

  Future<List<ExampleEntry>> getEntries() {
    return _db.managers.exampleEntries.get();
  }

  Future<ExampleEntry> addEntry(String value) {
    return _db.managers.exampleEntries.createReturning(
      (entry) => entry(value: value),
    );
  }
}
