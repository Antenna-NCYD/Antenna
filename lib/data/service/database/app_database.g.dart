// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ExampleEntriesTable extends ExampleEntries
    with TableInfo<$ExampleEntriesTable, ExampleEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExampleEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, value, note];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'example_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExampleEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExampleEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExampleEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $ExampleEntriesTable createAlias(String alias) {
    return $ExampleEntriesTable(attachedDatabase, alias);
  }
}

class ExampleEntriesCompanion extends UpdateCompanion<ExampleEntry> {
  final Value<int> id;
  final Value<String> value;
  final Value<String?> note;
  const ExampleEntriesCompanion({
    this.id = const Value.absent(),
    this.value = const Value.absent(),
    this.note = const Value.absent(),
  });
  ExampleEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String value,
    this.note = const Value.absent(),
  }) : value = Value(value);
  static Insertable<ExampleEntry> custom({
    Expression<int>? id,
    Expression<String>? value,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (value != null) 'value': value,
      if (note != null) 'note': note,
    });
  }

  ExampleEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? value,
    Value<String?>? note,
  }) {
    return ExampleEntriesCompanion(
      id: id ?? this.id,
      value: value ?? this.value,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExampleEntriesCompanion(')
          ..write('id: $id, ')
          ..write('value: $value, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ExampleEntriesTable exampleEntries = $ExampleEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [exampleEntries];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$ExampleEntriesTableCreateCompanionBuilder =
    ExampleEntriesCompanion Function({
      Value<int> id,
      required String value,
      Value<String?> note,
    });
typedef $$ExampleEntriesTableUpdateCompanionBuilder =
    ExampleEntriesCompanion Function({
      Value<int> id,
      Value<String> value,
      Value<String?> note,
    });

class $$ExampleEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ExampleEntriesTable> {
  $$ExampleEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExampleEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExampleEntriesTable> {
  $$ExampleEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExampleEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExampleEntriesTable> {
  $$ExampleEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$ExampleEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExampleEntriesTable,
          ExampleEntry,
          $$ExampleEntriesTableFilterComposer,
          $$ExampleEntriesTableOrderingComposer,
          $$ExampleEntriesTableAnnotationComposer,
          $$ExampleEntriesTableCreateCompanionBuilder,
          $$ExampleEntriesTableUpdateCompanionBuilder,
          (
            ExampleEntry,
            BaseReferences<_$AppDatabase, $ExampleEntriesTable, ExampleEntry>,
          ),
          ExampleEntry,
          PrefetchHooks Function()
        > {
  $$ExampleEntriesTableTableManager(
    _$AppDatabase db,
    $ExampleEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExampleEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExampleEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExampleEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => ExampleEntriesCompanion(id: id, value: value, note: note),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String value,
                Value<String?> note = const Value.absent(),
              }) => ExampleEntriesCompanion.insert(
                id: id,
                value: value,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExampleEntriesTable, ExampleEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ExampleEntriesTable,
                    ExampleEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExampleEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExampleEntriesTable,
      ExampleEntry,
      $$ExampleEntriesTableFilterComposer,
      $$ExampleEntriesTableOrderingComposer,
      $$ExampleEntriesTableAnnotationComposer,
      $$ExampleEntriesTableCreateCompanionBuilder,
      $$ExampleEntriesTableUpdateCompanionBuilder,
      (
        ExampleEntry,
        BaseReferences<_$AppDatabase, $ExampleEntriesTable, ExampleEntry>,
      ),
      ExampleEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ExampleEntriesTableTableManager get exampleEntries =>
      $$ExampleEntriesTableTableManager(_db, _db.exampleEntries);
}
