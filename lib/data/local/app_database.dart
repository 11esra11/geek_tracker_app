import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DataClassName('UniverseRow')
class Universes extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get accentColorHex =>
      text().withDefault(const Constant('#6200EE'))();
  TextColumn get coverUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MediaItemRow')
@TableIndex(name: 'idx_media_items_universe', columns: {#universeId})
class MediaItems extends Table {
  TextColumn get id => text()();
  TextColumn get universeId => text().references(Universes, #id)();
  TextColumn get title => text()();
  TextColumn get type => text()(); // 'movie' | 'series'
  DateTimeColumn get releaseDate => dateTime()();
  IntColumn get storyOrder => integer()();
  TextColumn get synopsis => text().withDefault(const Constant(''))();
  IntColumn get runtimeMinutes => integer().nullable()();
  IntColumn get seasons => integer().nullable()();
  TextColumn get posterUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Kullanıcıya ait veri: katalogdan bilerek ayrı tutuluyor.
@DataClassName('UserProgressRow')
class UserProgressEntries extends Table {
  @override
  String get tableName => 'user_progress';

  TextColumn get mediaItemId => text().references(MediaItems, #id)();
  BoolColumn get isWatched => boolean().withDefault(const Constant(false))();
  DateTimeColumn get watchedAt => dateTime().nullable()();
  TextColumn get tags => text().withDefault(const Constant(''))(); // "loved,standalone"
  TextColumn get personalNote => text().withDefault(const Constant(''))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {mediaItemId};
}

@DriftDatabase(tables: [Universes, MediaItems, UserProgressEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'geek_tracker'));

  // Test amaçlı (in-memory DB vb.) kullanım için
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}