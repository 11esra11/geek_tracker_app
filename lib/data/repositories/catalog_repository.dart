import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../local/app_database.dart';
import '../models/models.dart';
import '../seed/seed_loader.dart';

class CatalogRepository {
  final AppDatabase _db;
  CatalogRepository(this._db);

  // ---------------------------------------------------------------------------
  // SEED: JSON -> DB (katalog tablolarına güvenli upsert, user_progress'e dokunmaz)
  // ---------------------------------------------------------------------------
  Future<void> seedFromAssets() async {
    final universes = await SeedLoader.load();

    await _db.transaction(() async {
      await _db.batch((batch) {
        // Önce evrenler (foreign key sırası)
        batch.insertAllOnConflictUpdate(
          _db.universes,
          universes
              .map((u) => UniversesCompanion(
                    id: Value(u.id),
                    name: Value(u.name),
                    description: Value(u.description),
                    accentColorHex: Value(u.accentColorHex),
                    coverUrl: Value(u.coverUrl),
                  ))
              .toList(),
        );

        // Sonra yapımlar
        batch.insertAllOnConflictUpdate(
          _db.mediaItems,
          [
            for (final u in universes)
              for (final i in u.items)
                MediaItemsCompanion(
                  id: Value(i.id),
                  universeId: Value(u.id),
                  title: Value(i.title),
                  type: Value(i.type.name),
                  releaseDate: Value(i.releaseDate),
                  storyOrder: Value(i.storyOrder),
                  synopsis: Value(i.synopsis),
                  runtimeMinutes: Value(i.runtimeMinutes),
                  seasons: Value(i.seasons),
                  posterUrl: Value(i.posterUrl),
                ),
          ],
        );
      });
    });

    debugPrint('Seed tamam: ${universes.length} evren, '
        '${universes.fold<int>(0, (s, u) => s + u.items.length)} yapım.');
  }

  // ---------------------------------------------------------------------------
  // KATALOG OKUMA
  // ---------------------------------------------------------------------------
  Future<List<Universe>> getUniverses() async {
    final universeRows = await _db.select(_db.universes).get();
    final itemRows = await _db.select(_db.mediaItems).get();

    final itemsByUniverse = <String, List<MediaItem>>{};
    for (final r in itemRows) {
      itemsByUniverse.putIfAbsent(r.universeId, () => []).add(_toMediaItem(r));
    }

    return universeRows
        .map((r) => Universe(
              id: r.id,
              name: r.name,
              description: r.description,
              accentColorHex: r.accentColorHex,
              coverUrl: r.coverUrl,
              items: itemsByUniverse[r.id] ?? const [],
            ))
        .toList();
  }

  // ---------------------------------------------------------------------------
  // KULLANICI İLERLEMESİ
  // ---------------------------------------------------------------------------

  /// mediaItemId -> UserProgress. Sadece kullanıcının dokunduğu yapımlar burada olur.
  Stream<Map<String, UserProgress>> watchProgressMap() {
    return _db.select(_db.userProgressEntries).watch().map(
          (rows) => {for (final r in rows) r.mediaItemId: _toProgress(r)},
        );
  }

  Future<UserProgress> getProgress(String mediaItemId) async {
    final row = await (_db.select(_db.userProgressEntries)
          ..where((t) => t.mediaItemId.equals(mediaItemId)))
        .getSingleOrNull();
    return row == null ? UserProgress.initial(mediaItemId) : _toProgress(row);
  }

  Future<void> saveProgress(UserProgress p) {
    return _db.into(_db.userProgressEntries).insertOnConflictUpdate(
          UserProgressEntriesCompanion(
            mediaItemId: Value(p.mediaItemId),
            isWatched: Value(p.isWatched),
            watchedAt: Value(p.watchedAt),
            tags: Value(p.tags.map((e) => e.name).join(',')),
            personalNote: Value(p.personalNote),
            updatedAt: Value(p.updatedAt),
          ),
        );
  }

  Future<void> setWatched(String mediaItemId, bool watched) async {
    final current = await getProgress(mediaItemId);
    await saveProgress(
      watched
          ? current.copyWith(isWatched: true, watchedAt: DateTime.now().toUtc())
          : current.copyWith(isWatched: false, clearWatchedAt: true),
    );
  }

  // ---------------------------------------------------------------------------
  // Row -> Model dönüşümleri
  // ---------------------------------------------------------------------------
  MediaItem _toMediaItem(MediaItemRow r) => MediaItem(
        id: r.id,
        universeId: r.universeId,
        title: r.title,
        type: MediaType.fromString(r.type),
        releaseDate: r.releaseDate,
        storyOrder: r.storyOrder,
        synopsis: r.synopsis,
        runtimeMinutes: r.runtimeMinutes,
        seasons: r.seasons,
        posterUrl: r.posterUrl,
      );

  UserProgress _toProgress(UserProgressRow r) => UserProgress(
        mediaItemId: r.mediaItemId,
        isWatched: r.isWatched,
        watchedAt: r.watchedAt,
        tags: r.tags.isEmpty
            ? const {}
            : r.tags.split(',').map(UserTag.fromString).toSet(),
        personalNote: r.personalNote,
        updatedAt: r.updatedAt.toUtc(),
      );
}