import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/utils/color_utils.dart';
import '../../core/utils/user_tag_ui.dart';
import '../../core/widgets/media_widgets.dart';
import '../../data/models/models.dart';

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  UserTag? _tagFilter;
  bool _notesOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entriesAsync = ref.watch(allEntriesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Etiketlerim & Notlarım'), centerTitle: false),
      body: entriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Hata: $e')),
        data: _buildContent,
      ),
    );
  }

  Widget _buildContent(List<MediaEntry> entries) {
    // Temel küme: en az bir etiketi olan VEYA notu olan yapımlar
    final base = entries.where((e) => e.tags.isNotEmpty || e.hasNote).toList();

    final q = _query.trim().toLowerCase();
    final filtered = base.where((e) {
      if (_tagFilter != null && !e.tags.contains(_tagFilter)) return false;
      if (_notesOnly && !e.hasNote) return false;
      if (q.isNotEmpty &&
          !e.item.title.toLowerCase().contains(q) &&
          !e.note.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).sortedBy((e) => e.progress!.updatedAt).reversed.toList();

    final allSelected = _tagFilter == null && !_notesOnly;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Başlık veya notlarda ara…',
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    ChoiceChip(
                      showCheckmark: false,
                      label: Text('Tümü (${base.length})'),
                      selected: allSelected,
                      onSelected: (_) => setState(() {
                        _tagFilter = null;
                        _notesOnly = false;
                      }),
                    ),
                    for (final t in UserTag.values)
                      ChoiceChip(
                        showCheckmark: false,
                        avatar: Icon(t.icon, size: 16, color: t.color),
                        label: Text(
                            '${t.label} (${base.where((e) => e.tags.contains(t)).length})'),
                        selected: _tagFilter == t,
                        onSelected: (s) => setState(() {
                          _tagFilter = s ? t : null;
                          _notesOnly = false;
                        }),
                      ),
                    ChoiceChip(
                      showCheckmark: false,
                      avatar: const Icon(Icons.sticky_note_2_outlined, size: 16),
                      label: Text('Notlu (${base.where((e) => e.hasNote).length})'),
                      selected: _notesOnly,
                      onSelected: (s) => setState(() {
                        _notesOnly = s;
                        _tagFilter = null;
                      }),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: base.isEmpty
                  ? const EmptyState(
                      icon: Icons.bookmarks_outlined,
                      message:
                          'Henüz etiketlediğin ya da not yazdığın bir yapım yok.\n'
                          'Bir yapımın detayına girip etiket seçebilir veya not alabilirsin.',
                    )
                  : filtered.isEmpty
                      ? const EmptyState(
                          icon: Icons.filter_alt_off_outlined,
                          message: 'Filtrelere uyan yapım yok.',
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (context, i) =>
                              _LibraryCard(entry: filtered[i]),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LibraryCard extends StatelessWidget {
  final MediaEntry entry;
  const _LibraryCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = colorFromHex(entry.universe.accentColorHex);
    final isMovie = entry.item.type == MediaType.movie;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context
            .push('/universe/${entry.universe.id}/item/${entry.item.id}'),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 5, color: accent),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              entry.item.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                          if (entry.isWatched)
                            Icon(Icons.check_circle, size: 20, color: accent),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${entry.universe.name} • ${isMovie ? 'Film' : 'Dizi'}',
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant),
                      ),
                      if (entry.tags.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [for (final t in entry.tags) TagPill(t)],
                        ),
                      ],
                      if (entry.hasNote) ...[
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.sticky_note_2_outlined,
                                size: 16,
                                color: theme.colorScheme.onSurfaceVariant),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                entry.note.trim(),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}