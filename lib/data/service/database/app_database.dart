import 'package:antenna/data/service/database/tables/contact_table.dart';
import 'package:antenna/data/service/database/tables/conversations_table.dart';
import 'package:antenna/data/service/database/tables/group_chats_table.dart';
import 'package:antenna/data/service/database/tables/group_members_table.dart';
import 'package:antenna/data/service/group_service.dart';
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
import 'tables/message_table.dart';
import 'tables/profile_table.dart';
import 'package:antenna/domain/models/message.dart';
import '../../../domain/models/profile.dart';

part 'app_database.g.dart';

const String databaseName = 'antenna';

void configureConnection(CommonDatabase rawDb) {
  rawDb.execute('PRAGMA journal_mode = WAL;');
}

@DriftDatabase(
  tables: [
    ExampleEntries,
    Messages,
    Profiles,
    GroupChats,
    GroupMembers,
    Contacts,
    Conversations,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor, {this.validateSchemaOnOpen = kDebugMode});

  AppDatabase.defaults(AppConfig config)
    : validateSchemaOnOpen =
          kDebugMode || config.environment != AppEnvironment.release,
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
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },

      onUpgrade: (Migrator m, int from, int to) async {
        await customStatement('PRAGMA foreign_keys = OFF;');

        await transaction(() async {
          await stepByStep(
            from1To2: (m, schema) async {
              await m.addColumn(
                schema.exampleEntries,
                schema.exampleEntries.note,
              );
            },
            from2To3: (m, schema) async {
              await m.createTable(schema.messages);
            },
            from3To4: (m, schema) async {
              await m.deleteTable('messages');
              await m.createTable(schema.messages);
            },
            from4To5: (m, schema) async {
              await m.createTable(schema.profiles);
            },
            from5To6: (m, schema) async {
              await m.createTable(schema.groupChats);
              await m.createTable(schema.groupMembers);
            },
            from6To7: (m, schema) async {
              await m.createTable(schema.contacts);
            },
            from7To8: (m, schema) async {
              await m.deleteTable('messages');
              await m.createTable(schema.conversations);
              await m.createTable(schema.messages);
            },
          )(m, from, to);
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
