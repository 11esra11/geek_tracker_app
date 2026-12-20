import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/local/app_database.dart';
import '../data/models/models.dart';
import '../data/repositories/catalog_repository.dart';

/// main.dart içinde override edilir (DB açılışı ve seed orada yapılıyor).
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider main.dart içinde override edilmeli'),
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

enum SortMode { story, release }

class SortModeNotifier extends Notifier<SortMode> {
  @override
  SortMode build() => SortMode.story;

  void set(SortMode mode) => state = mode;
}

final sortModeProvider =
    NotifierProvider<SortModeNotifier, SortMode>(SortModeNotifier.new);