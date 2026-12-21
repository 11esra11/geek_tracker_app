import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/utils/color_utils.dart';
import '../../core/widgets/media_widgets.dart';
import '../../data/models/models.dart';

class _NextUpData {
  final Universe universe;
  final int total;
  final int watched;
  final MediaEntry? next; // null = evren tamamlanmış
  const _NextUpData({
    required this.universe,
    required this.total,
    required this.watched,
    required this.next,
  });
}

class NextUpScreen extends ConsumerWidget {
  const NextUpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesAsync = ref.watch(allEntriesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Sıradaki'), centerTitle: false),
      body: entriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Hata: $e')),
        data: (entries) {
          final data = groupBy(entries, (MediaEntry e) => e.universe.id)
              .values
              .map((list) {
            final sorted = list.sortedBy((e) => e.item.storyOrder);
            return _NextUpData(
              universe: list.first.universe,
              total: sorted.length,
              watched: sorted.where((e) => e.isWatched).length,
              next: sorted.firstWhereOrNull((e) => !e.isWatched),
            );
          }).toList();

          if (data.isEmpty) {
            return const EmptyState(
              icon: Icons.movie_filter_outlined,
              message: 'Katalogda henüz evren yok.',
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(20),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 480,
              mainAxisExtent: 240,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: data.length,
            itemBuilder: (context, i) => _NextUpCard(
              data: data[i],
              onMarkWatched: (id) =>
                  ref.read(catalogRepositoryProvider).setWatched(id, true),
            ),
          );
        },
      ),
    );
  }
}

class _NextUpCard extends StatelessWidget {
  final _NextUpData data;
  final ValueChanged<String> onMarkWatched;
  const _NextUpCard({required this.data, required this.onMarkWatched});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = colorFromHex(data.universe.accentColorHex);
    final next = data.next;
    final progress = data.total == 0 ? 0.0 : data.watched / data.total;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: next == null
            ? () => context.push('/universe/${data.universe.id}')
            : () => context
                .push('/universe/${data.universe.id}/item/${next.item.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration:
                        BoxDecoration(color: accent, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      data.universe.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                  Text('${data.watched}/${data.total}',
                      style: theme.textTheme.labelMedium),
                ],
              ),
              const SizedBox(height: 12),
              if (next != null) ...[
                Text('Sıradaki yapım',
                    style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 2),
                Text(
                  next.item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  'Story #${next.item.storyOrder} • '
                  '${next.item.type == MediaType.movie ? 'Film' : 'Dizi'} • '
                  '${next.item.releaseDate.year}',
                  style: theme.textTheme.bodySmall,
                ),
              ] else
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle, size: 40, color: accent),
                        const SizedBox(height: 8),
                        const Text('Tüm yapımlar izlendi'),
                      ],
                    ),
                  ),
                ),
              if (next != null) const Spacer(),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  color: accent,
                  backgroundColor: Colors.white10,
                ),
              ),
              const SizedBox(height: 10),
              if (next != null)
                Row(
                  children: [
                    Text('Kalan: ${data.total - data.watched} yapım',
                        style: theme.textTheme.labelMedium),
                    const Spacer(),
                    FilledButton.tonalIcon(
                      onPressed: () => onMarkWatched(next.item.id),
                      icon: const Icon(Icons.check, size: 18),
                      label: const Text('İzlendi'),
                    ),
                  ],
                )
              else
                Text('%100 tamamlandı', style: theme.textTheme.labelMedium),
            ],
          ),
        ),
      ),
    );
  }
}