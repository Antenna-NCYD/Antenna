import 'package:antenna/data/service/database/tables/contact_table.dart';
import 'package:antenna/data/service/database/tables/conversations_table.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/common.dart';
import 'package:antenna/domain/models/conversation.dart';
import '../../../config/environment.dart';
import 'tables/message_table.dart';
import 'tables/profile_table.dart';
import 'package:antenna/domain/models/message.dart';
import '../../../domain/models/profile.dart';

part 'app_database.g.dart';

const String databaseName = 'antenna';

void configureConnection(CommonDatabase rawDb) {
  rawDb.execute('PRAGMA journal_mode = WAL;');
}

@DriftDatabase(tables: [Messages, Profiles, Contacts, Conversations])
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
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },

      beforeOpen: (details) async {
        // Without this, SQLite ignores the ON DELETE CASCADE of the messages.
        await customStatement('PRAGMA foreign_keys = ON;');
        await customStatement(
          'DELETE FROM messages WHERE conversation_id NOT IN '
          '(SELECT id FROM conversations)',
        );
      },

      onUpgrade: (Migrator m, int from, int to) async {
        /// No database version upgrade yet
        //   await customStatement('PRAGMA foreign_keys = OFF;');
        //
        //   await transaction(() async {
        //     await stepByStep(
        //       from1To2: (m, schema) async {
        //         await m.addColumn(
        //           schema.exampleEntries,
        //           schema.exampleEntries.note,
        //         );
        //       },
        //       from2To3: (m, schema) async {
        //         await m.createTable(schema.messages);
        //       },
        //       from3To4: (m, schema) async {
        //         await m.deleteTable('messages');
        //         await m.createTable(schema.messages);
        //       },
        //       from4To5: (m, schema) async {
        //         await m.createTable(schema.profiles);
        //       },
        //       from5To6: (m, schema) async {
        //         await m.createTable(schema.groupChats);
        //         await m.createTable(schema.groupMembers);
        //       },
        //       from6To7: (m, schema) async {
        //         await m.createTable(schema.contacts);
        //       },
        //       from7To8: (m, schema) async {
        //         await m.deleteTable('messages');
        //         await m.createTable(schema.conversations);
        //         await m.createTable(schema.messages);
        //       },
        //     )(m, from, to);
        //   });
        //
        //   if (kDebugMode) {
        //     final wrongForeignKeys = await customSelect(
        //       'PRAGMA foreign_key_check;',
        //     ).get();
        //     assert(
        //       wrongForeignKeys.isEmpty,
        //       '${wrongForeignKeys.map((e) => e.data)}',
        //     );
        //   }
        // },
        //
        // beforeOpen: (details) async {
        //   await customStatement('PRAGMA foreign_keys = ON;');
        //   if (validateSchemaOnOpen) {
        //     await validateDatabaseSchema();
        //   }
      },
    );
  }
}
