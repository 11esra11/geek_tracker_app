import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/utils/color_utils.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/user_tag_ui.dart';
import '../../core/widgets/media_widgets.dart';
import '../../data/models/models.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesAsync = ref.watch(allEntriesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('İstatistikler'), centerTitle: false),
      body: entriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Hata: $e')),
        data: (entries) => _StatsBody(entries: entries),
      ),
    );
  }
}

class _StatsBody extends StatelessWidget {
  final List<MediaEntry> entries;
  const _StatsBody({required this.entries});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final total = entries.length;
    final watched = entries.where((e) => e.isWatched).toList();
    final movies = entries.where((e) => e.item.type == MediaType.movie);
    final series = entries.where((e) => e.item.type == MediaType.series);
    final watchedMovies =
        watched.where((e) => e.item.type == MediaType.movie).toList();
    final watchedSeries =
        watched.where((e) => e.item.type == MediaType.series).toList();
    final movieMinutes = watchedMovies.fold<int>(
        0, (sum, e) => sum + (e.item.runtimeMinutes ?? 0));
    final noteCount = entries.where((e) => e.hasNote).length;
    final overall = total == 0 ? 0.0 : watched.length / total;

    final tagCounts = {
      for (final t in UserTag.values)
        t: entries.where((e) => e.tags.contains(t)).length,
    };
    final maxTag = tagCounts.values.fold<int>(0, math.max);

    final universeGroups =
        groupBy(entries, (MediaEntry e) => e.universe.id).values.toList();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // --- Özet kutucukları ---
            LayoutBuilder(builder: (context, c) {
              const spacing = 12.0;
              final cols = c.maxWidth >= 700 ? 4 : 2;
              final w = (c.maxWidth - spacing * (cols - 1)) / cols;
              Widget tile(IconData icon, String value, String label) =>
                  SizedBox(
                      width: w,
                      child: _StatTile(icon: icon, value: value, label: label));
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  tile(Icons.check_circle_outline,
                      '${watched.length}/$total', 'Toplam izlenen'),
                  tile(Icons.movie_outlined,
                      '${watchedMovies.length}/${movies.length}', 'Film'),
                  tile(Icons.tv,
                      '${watchedSeries.length}/${series.length}', 'Dizi'),
                  tile(Icons.schedule, formatMinutes(movieMinutes),
                      'İzlenen film süresi'),
                ],
              );
            }),
            const SizedBox(height: 16),

            // --- Genel ilerleme ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader('Genel İlerleme',
                        icon: Icons.trending_up),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('%${(overall * 100).round()}',
                            style: theme.textTheme.displaySmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w800)),
                        const SizedBox(width: 12),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                              'tüm evrenlerde ${watched.length}/$total yapım'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: overall,
                        minHeight: 12,
                        backgroundColor: Colors.white10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // --- Evren bazlı ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader('Evren Bazlı',
                        icon: Icons.public),
                    for (final group in universeGroups)
                      _UniverseBar(
                        name: group.first.universe.name,
                        color: colorFromHex(group.first.universe.accentColorHex),
                        watched: group.where((e) => e.isWatched).length,
                        total: group.length,
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // --- Etiket dağılımı ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader('Etiket Dağılımı',
                        icon: Icons.bookmarks_outlined),
                    for (final t in UserTag.values)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Icon(t.icon, size: 18, color: t.color),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 140,
                              child: Text(t.label,
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: maxTag == 0
                                      ? 0
                                      : tagCounts[t]! / maxTag,
                                  minHeight: 10,
                                  color: t.color,
                                  backgroundColor: Colors.white10,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              width: 32,
                              child: Text('${tagCounts[t]}',
                                  textAlign: TextAlign.end,
                                  style: theme.textTheme.labelLarge),
                            ),
                          ],
                        ),
                      ),
                    const Divider(height: 24),
                    Row(
                      children: [
                        const Icon(Icons.sticky_note_2_outlined, size: 18),
                        const SizedBox(width: 8),
                        Text('Kişisel not yazılan yapım: $noteCount'),
                      ],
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

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatTile({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: theme.colorScheme.primary),
            const SizedBox(height: 10),
            Text(value,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(label,
                style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}

class _UniverseBar extends StatelessWidget {
  final String name;
  final Color color;
  final int watched;
  final int total;
  const _UniverseBar({
    required this.name,
    required this.color,
    required this.watched,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final value = total == 0 ? 0.0 : watched / total;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall),
              ),
              Text('$watched/$total • %${(value * 100).round()}',
                  style: theme.textTheme.labelMedium),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 10,
              color: color,
              backgroundColor: Colors.white10,
            ),
          ),
        ],
      ),
    );
  }
}