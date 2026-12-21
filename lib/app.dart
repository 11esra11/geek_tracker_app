import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_colors.dart';
import 'features/calendar/calendar_screen.dart';
import 'features/library/library_screen.dart';
import 'features/media_detail/media_detail_screen.dart';
import 'features/next_up/next_up_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/shell/main_shell.dart';
import 'features/stats/stats_screen.dart';
import 'features/sync/sync_screen.dart';
import 'features/universe_detail/universe_detail_screen.dart';
import 'features/universes/universes_screen.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    // Yan menülü ana kabuk: her sekme kendi durumunu (scroll, filtre) korur.
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/', builder: (_, __) => const UniversesScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/next', builder: (_, __) => const NextUpScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/library', builder: (_, __) => const LibraryScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/calendar', builder: (_, __) => const CalendarScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/stats', builder: (_, __) => const StatsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/sync', builder: (_, __) => const SyncScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
        ]),
      ],
    ),

    // Detay sayfaları menünün üstüne tam ekran açılır; geri dönünce
    // kullanıcı geldiği sekmeye döner.
    GoRoute(
      path: '/universe/:universeId',
      builder: (context, state) => UniverseDetailScreen(
        universeId: state.pathParameters['universeId']!,
      ),
      routes: [
        GoRoute(
          path: 'item/:itemId',
          builder: (context, state) => MediaDetailScreen(
            itemId: state.pathParameters['itemId']!,
          ),
        ),
      ],
    ),
  ],
);

class GeekTrackerApp extends StatelessWidget {
  const GeekTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.dark,
    ).copyWith(surface: AppColors.background);

    return MaterialApp.router(
      title: 'Geek Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        cardTheme: CardThemeData(
          color: AppColors.surface,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppColors.outline),
          ),
        ),
      ),
      routerConfig: _router,
    );
  }
}