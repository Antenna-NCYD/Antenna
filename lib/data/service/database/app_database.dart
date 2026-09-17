import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/common.dart';

import '../../../config/environment.dart';
import '../../../domain/models/example_entry.dart';
import 'app_database.steps.dart';
import 'tables/example_table.dart';

part 'app_database.g.dart';

const String databaseName = 'antenna';

void configureConnection(CommonDatabase rawDb) {
  rawDb.execute('PRAGMA journal_mode = WAL;');
}

@DriftDatabase(tables: [ExampleEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor, {this.validateSchemaOnOpen = kDebugMode});

  AppDatabase.defaults(AppConfig config)
    : validateSchemaOnOpen =
          kDebugMode || config.environment != AppEnvironment.production,
      super(
        driftDatabase(
          name: databaseName,
          native: DriftNativeOptions(
            setup: configureConnection,
            databaseDirectory: getApplicationSupportDirectory,
          ),
        ),
      );

  final bool validateSchemaOnOpen;

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        await customStatement('PRAGMA foreign_keys = OFF;');

        await transaction(() async {
          await m.runMigrationSteps(
            from: from,
            to: to,
            steps: migrationSteps(
              from1To2: (m, schema) async {
                await m.addColumn(
                  schema.exampleEntries,
                  schema.exampleEntries.note,
                );
              },
            ),
          );
        });

        if (kDebugMode) {
          final wrongForeignKeys = await customSelect(
            'PRAGMA foreign_key_check;',
          ).get();
          assert(
            wrongForeignKeys.isEmpty,
            '${wrongForeignKeys.map((e) => e.data)}',
          );
        }

        await customStatement('PRAGMA foreign_keys = ON;');
      },
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON;');
        if (validateSchemaOnOpen) {
          await validateDatabaseSchema();
        }
      },
    );
  }
}
