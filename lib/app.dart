import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'features/media_detail/media_detail_screen.dart';
import 'features/universe_detail/universe_detail_screen.dart';
import 'features/universes/universes_screen.dart';

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const UniversesScreen(),
      routes: [
        GoRoute(
          path: 'universe/:universeId',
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
    ),
  ],
);

class GeekTrackerApp extends StatelessWidget {
  const GeekTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Geek Tracker',
      debugShowCheckedModeBanner: false,
            theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFF0E0E14),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0E0E14),
          elevation: 0,
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF171721),
        ),
      ),

      routerConfig: _router,
    );
  }
}