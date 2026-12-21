import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/utils/color_utils.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/media_widgets.dart';
import '../../data/models/models.dart';

class UniversesScreen extends ConsumerWidget {
  const UniversesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final universesAsync = ref.watch(universesProvider);
    final progress = ref.watch(progressMapProvider).asData?.value ??
        const <String, UserProgress>{};
    final entries =
        ref.watch(allEntriesProvider).asData?.value ?? const <MediaEntry>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Evrenler'),
        centerTitle: false,
      ),
      body: universesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Hata: $e')),
        data: (universes) => ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            _ResponsiveCardGrid(universes: universes, progress: progress),
            const SizedBox(height: 16),
            _ActivityBand(entries: entries),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Kart ızgarası: aynı satırdaki kartlar eşit yükseklikte olur,
// açıklama metni kesilmez.
// -----------------------------------------------------------------------------
class _ResponsiveCardGrid extends StatelessWidget {
  final List<Universe> universes;
  final Map<String, UserProgress> progress;
  const _ResponsiveCardGrid({required this.universes, required this.progress});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final cols = math.max(1, (constraints.maxWidth / 400).floor());
      final rows = <Widget>[];

      for (var i = 0; i < universes.length; i += cols) {
        final slice = universes.skip(i).take(cols).toList();
        rows.add(Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var j = 0; j < cols; j++) ...[
                  if (j > 0) const SizedBox(width: 16),
                  Expanded(
                    child: j < slice.length
                        ? _UniverseCard(
                            universe: slice[j],
                            stats: UniverseStats.compute(slice[j], progress),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ));
      }
      return Column(children: rows);
    });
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Cover(universe: universe, accent: accent, percent: stats.percent),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      universe.name,
                      style: theme.textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      universe.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 12),
                    const Spacer(),
                    Wrap(
                      spacing: 16,
                      runSpacing: 4,
                      children: [
                        _StatPill(
                          icon: Icons.movie_outlined,
                          text: 'Film ${stats.watchedMovies}/${stats.movies}',
                        ),
                        _StatPill(
                          icon: Icons.tv,
                          text: 'Dizi ${stats.watchedSeries}/${stats.series}',
                        ),
                        _StatPill(
                          icon: Icons.layers_outlined,
                          text: '${stats.total} yapım',
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: stats.completion,
                        minHeight: 10,
                        color: accent,
                        backgroundColor: Colors.white10,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${stats.watched}/${stats.total} izlendi',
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

class _Cover extends StatelessWidget {
  final Universe universe;
  final Color accent;
  final int percent;
  const _Cover({
    required this.universe,
    required this.accent,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    final hasCover = (universe.coverUrl ?? '').isNotEmpty;

    return SizedBox(
      height: 140,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Taban: accent renginden degrade (görsel yoksa/yüklenemezse bu görünür)
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [accent, darken(accent, 0.38)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          if (!hasCover)
            Center(
              child: Icon(Icons.auto_awesome,
                  size: 64, color: Colors.white.withValues(alpha: 0.28)),
            ),
          if (hasCover)
            Image.network(
              universe.coverUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Center(
                child: Icon(Icons.auto_awesome,
                    size: 64, color: Colors.white.withValues(alpha: 0.28)),
              ),
            ),
          // Alt kenarda yumuşak geçiş
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 40,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Color(0x66000000)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          // Yüzde rozeti
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: accent.withValues(alpha: 0.7)),
              ),
              child: Text(
                '%$percent',
                style: TextStyle(
                  color: accent,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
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

// -----------------------------------------------------------------------------
// "Yaklaşan Yapımlar & Son İzlenenler" bandı (tamamen lokal DB verisi)
// -----------------------------------------------------------------------------
class _ActivityBand extends StatelessWidget {
  final List<MediaEntry> entries;
  const _ActivityBand({required this.entries});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final upcoming = entries
        .where((e) => e.item.releaseDate.isAfter(now))
        .sortedBy((e) => e.item.releaseDate)
        .take(8)
        .toList();

    final recent = entries
        .where((e) => e.isWatched && e.watchedAt != null)
        .sortedBy((e) => e.watchedAt!)
        .reversed
        .take(8)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader('Yaklaşan Yapımlar & Son İzlenenler',
            icon: Icons.bolt_rounded),
        if (upcoming.isEmpty && recent.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Henüz gösterilecek bir şey yok. Bir yapımı "izlendi" olarak '
                'işaretlediğinde burada görünecek.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
        if (upcoming.isNotEmpty)
          _Strip(
            label: 'Yaklaşan',
            cards: [
              for (final e in upcoming)
                MiniMediaCard(
                  entry: e,
                  badgeIcon: Icons.hourglass_bottom_rounded,
                  badgeText: countdownLabel(daysUntil(e.item.releaseDate)),
                  onTap: () => context
                      .push('/universe/${e.universe.id}/item/${e.item.id}'),
                ),
            ],
          ),
        if (recent.isNotEmpty)
          _Strip(
            label: 'Son İzlenenler',
            cards: [
              for (final e in recent)
                MiniMediaCard(
                  entry: e,
                  badgeIcon: Icons.check_circle_outline,
                  badgeText: agoLabel(e.watchedAt!),
                  onTap: () => context
                      .push('/universe/${e.universe.id}/item/${e.item.id}'),
                ),
            ],
          ),
      ],
    );
  }
}

class _Strip extends StatelessWidget {
  final String label;
  final List<Widget> cards;
  const _Strip({required this.label, required this.cards});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: theme.textTheme.labelLarge
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 8),
          SizedBox(
            height: 112,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: cards.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) => cards[i],
            ),
          ),
        ],
      ),
    );
  }
}