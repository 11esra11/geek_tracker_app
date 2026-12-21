import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/local/app_database.dart';
import '../data/models/models.dart';
import '../data/repositories/catalog_repository.dart';

/// main.dart içinde override edilir (DB açılışı ve seed orada yapılıyor).
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider main.dart içinde override edilmeli'),
);

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider main.dart içinde override edilmeli'),
);

final catalogRepositoryProvider = Provider<CatalogRepository>(
  (ref) => CatalogRepository(ref.watch(databaseProvider)),
);

/// Katalog uygulama çalışırken değişmediği için tek seferlik Future yeterli.
final universesProvider = FutureProvider<List<Universe>>(
  (ref) => ref.watch(catalogRepositoryProvider).getUniverses(),
);

/// mediaItemId -> UserProgress. DB değiştikçe otomatik yeni değer yayar.
final progressMapProvider = StreamProvider<Map<String, UserProgress>>(
  (ref) => ref.watch(catalogRepositoryProvider).watchProgressMap(),
);

// -----------------------------------------------------------------------------
// Katalog + ilerleme birleşimi: Sıradaki / Etiketler / Takvim / İstatistik
// ekranlarının ortak veri kaynağı.
// -----------------------------------------------------------------------------
class MediaEntry {
  final Universe universe;
  final MediaItem item;
  final UserProgress? progress;

  const MediaEntry({
    required this.universe,
    required this.item,
    required this.progress,
  });

  bool get isWatched => progress?.isWatched ?? false;
  DateTime? get watchedAt => progress?.watchedAt;
  Set<UserTag> get tags => progress?.tags ?? const {};
  String get note => progress?.personalNote ?? '';
  bool get hasNote => note.trim().isNotEmpty;
}

final allEntriesProvider = Provider<AsyncValue<List<MediaEntry>>>((ref) {
  final universes = ref.watch(universesProvider);
  final progress =
      ref.watch(progressMapProvider).asData?.value ?? const <String, UserProgress>{};

  return universes.whenData((list) => [
        for (final u in list)
          for (final i in u.items)
            MediaEntry(universe: u, item: i, progress: progress[i.id]),
      ]);
});

// -----------------------------------------------------------------------------
// Sıralama modu (varsayılan değer shared_preferences'ta saklanır)
// -----------------------------------------------------------------------------
enum SortMode { story, release }

const _kDefaultSortKey = 'default_sort_mode';

SortMode loadDefaultSortMode(SharedPreferences prefs) {
  final saved = prefs.getString(_kDefaultSortKey);
  return SortMode.values.firstWhere(
    (m) => m.name == saved,
    orElse: () => SortMode.story,
  );
}

class SortModeNotifier extends Notifier<SortMode> {
  @override
  SortMode build() => loadDefaultSortMode(ref.read(sharedPreferencesProvider));

  /// Geçici değişiklik (evren detayındaki toggle).
  void set(SortMode mode) => state = mode;

  /// Ayarlar ekranı: hem anlık hem kalıcı varsayılan olarak kaydeder.
  Future<void> setAsDefault(SortMode mode) async {
    state = mode;
    await ref
        .read(sharedPreferencesProvider)
        .setString(_kDefaultSortKey, mode.name);
  }
}

final sortModeProvider =
    NotifierProvider<SortModeNotifier, SortMode>(SortModeNotifier.new);