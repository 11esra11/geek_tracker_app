import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/utils/color_utils.dart';
import '../../data/models/models.dart';

class UniversesScreen extends ConsumerWidget {
  const UniversesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final universesAsync = ref.watch(universesProvider);
    final progress = ref.watch(progressMapProvider).asData?.value ??
        const <String, UserProgress>{};

    return Scaffold(
      appBar: AppBar(title: const Text('Geek Tracker')),
      body: universesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Hata: $e')),
        data: (universes) => GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 520,
            mainAxisExtent: 200,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: universes.length,
          itemBuilder: (context, i) => _UniverseCard(
            universe: universes[i],
            stats: UniverseStats.compute(universes[i], progress),
          ),
        ),
      ),
    );
  }
}

class _UniverseCard extends StatelessWidget {
  final Universe universe;
  final UniverseStats stats;
  const _UniverseCard({required this.universe, required this.stats});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = colorFromHex(universe.accentColorHex);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/universe/${universe.id}'),
        child: Row(
          children: [
            Container(width: 6, color: accent),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      universe.name,
                      style: theme.textTheme.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      universe.description,
                      style: theme.textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        _StatPill(
                          icon: Icons.movie_outlined,
                          text: 'Film ${stats.watchedMovies}/${stats.movies}',
                        ),
                        const SizedBox(width: 16),
                        _StatPill(
                          icon: Icons.tv,
                          text: 'Dizi ${stats.watchedSeries}/${stats.series}',
                        ),
                        const Spacer(),
                        Text('${stats.total} yapım',
                            style: theme.textTheme.labelMedium),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: stats.completion,
                        minHeight: 8,
                        color: accent,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${stats.watched}/${stats.total} izlendi • %${stats.percent}',
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String text;
  const _StatPill({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16),
        const SizedBox(width: 4),
        Text(text, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}