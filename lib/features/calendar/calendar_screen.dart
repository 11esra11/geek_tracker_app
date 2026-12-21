import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/utils/color_utils.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/media_widgets.dart';
import '../../data/models/models.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesAsync = ref.watch(allEntriesProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Takvim & Yaklaşanlar'),
          centerTitle: false,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.hourglass_bottom_rounded), text: 'Yaklaşan Yapımlar'),
              Tab(icon: Icon(Icons.history), text: 'İzleme Geçmişi'),
            ],
          ),
        ),
        body: entriesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Hata: $e')),
          data: (entries) => TabBarView(
            children: [
              _UpcomingList(entries: entries),
              _HistoryList(entries: entries),
            ],
          ),
        ),
      ),
    );
  }
}

void _open(BuildContext context, MediaEntry e) =>
    context.push('/universe/${e.universe.id}/item/${e.item.id}');

String _typeLabel(MediaItem i) => i.type == MediaType.movie ? 'Film' : 'Dizi';

// -----------------------------------------------------------------------------
class _UpcomingList extends StatelessWidget {
  final List<MediaEntry> entries;
  const _UpcomingList({required this.entries});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final upcoming = entries
        .where((e) => e.item.releaseDate.isAfter(now))
        .sortedBy((e) => e.item.releaseDate)
        .toList();

    if (upcoming.isEmpty) {
      return const EmptyState(
        icon: Icons.event_available_outlined,
        message: 'Yaklaşan yapım yok.\nKatalogdaki tüm yapımlar yayınlanmış görünüyor.',
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: upcoming.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final e = upcoming[i];
            final days = daysUntil(e.item.releaseDate);
            final accent = colorFromHex(e.universe.accentColorHex);
            return Card(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                onTap: () => _open(context, e),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                leading: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${days < 0 ? 0 : days}',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: accent)),
                      Text('gün',
                          style: TextStyle(fontSize: 10, color: accent)),
                    ],
                  ),
                ),
                title: Text(e.item.title,
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                subtitle: Text(
                    '${formatDate(e.item.releaseDate)} • ${e.universe.name} • ${_typeLabel(e.item)}'),
                trailing: Text(countdownLabel(days),
                    style: Theme.of(context).textTheme.labelLarge),
              ),
            );
          },
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
class _HistoryList extends StatelessWidget {
  final List<MediaEntry> entries;
  const _HistoryList({required this.entries});

  @override
  Widget build(BuildContext context) {
    final watched = entries
        .where((e) => e.isWatched && e.watchedAt != null)
        .sortedBy((e) => e.watchedAt!)
        .reversed
        .toList();

    if (watched.isEmpty) {
      return const EmptyState(
        icon: Icons.history_toggle_off,
        message: 'İzleme geçmişi boş.\nBir yapımı "izlendi" işaretlediğinde burada kronolojik olarak listelenir.',
      );
    }

    // Ay başlıkları + yapımlar tek düz listede
    final rows = <Object>[];
    String? lastKey;
    for (final e in watched) {
      final d = e.watchedAt!.toLocal();
      final key = '${d.year}-${d.month}';
      if (key != lastKey) {
        rows.add(formatMonthYear(d));
        lastKey = key;
      }
      rows.add(e);
    }

    final theme = Theme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: rows.length,
          itemBuilder: (context, i) {
            final row = rows[i];
            if (row is String) {
              return Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 8),
                child: Text(row,
                    style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700)),
              );
            }
            final e = row as MediaEntry;
            final accent = colorFromHex(e.universe.accentColorHex);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  onTap: () => _open(context, e),
                  leading: Icon(Icons.check_circle, color: accent),
                  title: Text(e.item.title,
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  subtitle:
                      Text('${e.universe.name} • ${_typeLabel(e.item)}'),
                  trailing: Text(formatDate(e.watchedAt!.toLocal()),
                      style: theme.textTheme.labelMedium),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}