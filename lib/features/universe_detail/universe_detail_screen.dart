import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/utils/color_utils.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/user_tag_ui.dart';
import '../../data/models/models.dart';

enum _WatchFilter {
  all('Tümü'),
  unwatched('İzlenmedi'),
  watched('İzlendi');

  final String label;
  const _WatchFilter(this.label);
}

class UniverseDetailScreen extends ConsumerStatefulWidget {
  final String universeId;
  const UniverseDetailScreen({super.key, required this.universeId});

  @override
  ConsumerState<UniverseDetailScreen> createState() =>
      _UniverseDetailScreenState();
}

class _UniverseDetailScreenState extends ConsumerState<UniverseDetailScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  _WatchFilter _watchFilter = _WatchFilter.all;
  MediaType? _typeFilter; // null = hepsi
  UserTag? _tagFilter; // null = tüm etiketler


  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final universesAsync = ref.watch(universesProvider);

    return universesAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('Hata: $e')),
      ),
      data: (universes) {
        final universe =
            universes.firstWhereOrNull((u) => u.id == widget.universeId);
        if (universe == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Evren bulunamadı')),
          );
        }
        return _buildContent(context, universe);
      },
    );
  }

  Widget _buildContent(BuildContext context, Universe universe) {
    final theme = Theme.of(context);
    final accent = colorFromHex(universe.accentColorHex);
    final progress = ref.watch(progressMapProvider).asData?.value ??
        const <String, UserProgress>{};
    final sortMode = ref.watch(sortModeProvider);
    final stats = UniverseStats.compute(universe, progress);

    final ordered = sortMode == SortMode.story
        ? universe.byStoryOrder
        : universe.byReleaseDate;

    final q = _query.trim().toLowerCase();
    final filtered = ordered.where((item) {
      final watched = progress[item.id]?.isWatched ?? false;
      if (_watchFilter == _WatchFilter.watched && !watched) return false;
      if (_watchFilter == _WatchFilter.unwatched && watched) return false;
      if (_typeFilter != null && item.type != _typeFilter) return false;
      if (_tagFilter != null &&
          !(progress[item.id]?.tags.contains(_tagFilter) ?? false)) {
        return false;
      }
      if (q.isNotEmpty && !item.title.toLowerCase().contains(q)) return false;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text(universe.name)),
      body: CustomScrollView(
        slivers: [
          // --- İstatistik başlığı ---
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('%${stats.percent}',
                          style: theme.textTheme.displaySmall
                              ?.copyWith(color: accent)),
                      const SizedBox(width: 12),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                            '${stats.watched}/${stats.total} yapım izlendi'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: stats.completion,
                      minHeight: 10,
                      color: accent,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.movie_outlined, size: 18),
                        label: Text(
                            'Film ${stats.watchedMovies}/${stats.movies}'),
                      ),
                      Chip(
                        avatar: const Icon(Icons.tv, size: 18),
                        label: Text(
                            'Dizi ${stats.watchedSeries}/${stats.series}'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // --- Sıralama modu ---
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SegmentedButton<SortMode>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                    value: SortMode.story,
                    icon: Icon(Icons.timeline),
                    label: Text('Storyline'),
                  ),
                  ButtonSegment(
                    value: SortMode.release,
                    icon: Icon(Icons.calendar_month),
                    label: Text('Yayın Tarihi'),
                  ),
                ],
                selected: {sortMode},
                onSelectionChanged: (s) =>
                    ref.read(sortModeProvider.notifier).set(s.first),
              ),
            ),
          ),

          // --- Arama ---
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Yapım ara…',
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                  isDense: true,
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        ),
                ),
              ),
            ),
          ),

          // --- Filtre çipleri ---
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final f in _WatchFilter.values)
                    ChoiceChip(
                      showCheckmark: false,
                      label: Text(f.label),
                      selected: _watchFilter == f,
                      onSelected: (_) => setState(() => _watchFilter = f),
                    ),
                  ChoiceChip(
                    showCheckmark: false,
                    label: const Text('Film'),
                    selected: _typeFilter == MediaType.movie,
                    onSelected: (s) => setState(
                        () => _typeFilter = s ? MediaType.movie : null),
                  ),
                  ChoiceChip(
                    showCheckmark: false,
                    label: const Text('Dizi'),
                    selected: _typeFilter == MediaType.series,
                    onSelected: (s) => setState(
                        () => _typeFilter = s ? MediaType.series : null),
                  ),
                  for (final tag in UserTag.values)
                    ChoiceChip(
                      showCheckmark: false,
                      avatar: Icon(tag.icon, size: 16, color: tag.color),
                      label: Text(tag.label),
                      selected: _tagFilter == tag,
                      onSelected: (s) =>
                          setState(() => _tagFilter = s ? tag : null),
                    ),
                ],
              ),
            ),
          ),


          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text('${filtered.length} yapım gösteriliyor',
                  style: theme.textTheme.labelMedium),
            ),
          ),

          // --- Liste ---
          if (filtered.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: Text('Filtrelere uyan yapım yok.')),
              ),
            )
          else
            SliverList.builder(
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final item = filtered[i];
                final p = progress[item.id];
                return _MediaTile(
                  item: item,
                  progress: p,
                  sortMode: sortMode,
                  onToggleWatched: (v) => ref
                      .read(catalogRepositoryProvider)
                      .setWatched(item.id, v),
                  onTap: () => context
                      .push('/universe/${universe.id}/item/${item.id}'),
                );
              },
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class _MediaTile extends StatelessWidget {
  final MediaItem item;
  final UserProgress? progress;
  final SortMode sortMode;
  final ValueChanged<bool> onToggleWatched;
  final VoidCallback onTap;

  const _MediaTile({
    required this.item,
    required this.progress,
    required this.sortMode,
    required this.onToggleWatched,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final typeLabel = item.type == MediaType.movie ? 'Film' : 'Dizi';
    final subtitle = sortMode == SortMode.story
        ? '#${item.storyOrder} • $typeLabel • ${item.releaseDate.year}'
        : '${formatDate(item.releaseDate)} • $typeLabel • Story #${item.storyOrder}';

    final tags = progress?.tags ?? const <UserTag>{};
    final hasNote = (progress?.personalNote ?? '').isNotEmpty;

    return ListTile(
      leading: Checkbox(
        value: progress?.isWatched ?? false,
        onChanged: (v) => onToggleWatched(v ?? false),
      ),
      title: Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(subtitle),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final t in tags) Icon(t.icon, size: 18, color: t.color),
          if (hasNote)
            const Padding(
              padding: EdgeInsets.only(left: 4),
              child: Icon(Icons.sticky_note_2_outlined, size: 18),
            ),
        ],
      ),
      onTap: onTap,
    );
  }
}