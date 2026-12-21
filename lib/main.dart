import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/providers.dart';
import 'data/local/app_database.dart';
import 'data/repositories/catalog_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('tr_TR');

  final prefs = await SharedPreferences.getInstance();
  final db = AppDatabase();
  final repo = CatalogRepository(db);
  await repo.seedFromAssets();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        databaseProvider.overrideWithValue(db),
        catalogRepositoryProvider.overrideWithValue(repo),
      ],
      child: const GeekTrackerApp(),
    ),
  );
}