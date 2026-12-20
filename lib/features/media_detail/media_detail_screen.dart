import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/user_tag_ui.dart';
import '../../data/models/models.dart';
import '../../data/repositories/catalog_repository.dart';

class MediaDetailScreen extends ConsumerStatefulWidget {
  final String itemId;
  const MediaDetailScreen({super.key, required this.itemId});

  @override
  ConsumerState<MediaDetailScreen> createState() => _MediaDetailScreenState();
}

class _MediaDetailScreenState extends ConsumerState<MediaDetailScreen> {
  final _noteController = TextEditingController();
  late final CatalogRepository _repo;
  UserProgress? _progress;

  bool get _noteDirty =>
      _progress != null && _noteController.text != _progress!.personalNote;

  @override
  void initState() {
    super.initState();
    _repo = ref.read(catalogRepositoryProvider);
    _load();
  }

  Future<void> _load() async {
    final p = await _repo.getProgress(widget.itemId);
    if (!mounted) return;
    setState(() {
      _progress = p;
      _noteController.text = p.personalNote;
    });
  }

  Future<void> _refresh() async {
    final p = await _repo.getProgress(widget.itemId);
    if (mounted) setState(() => _progress = p);
  }

  Future<void> _toggleWatched(bool value) async {
    await _repo.setWatched(widget.itemId, value);
    await _refresh();
  }

  Future<void> _toggleTag(UserTag tag) async {
    final current = _progress!;
    final tags = {...current.tags};
    if (!tags.remove(tag)) {
      tags.add(tag);
      // Sevdim, İdare Eder ve Sevmedim aynı anda seçilemez
      if (tag == UserTag.loved) {
        tags.removeAll([UserTag.okay, UserTag.disliked]);
      } else if (tag == UserTag.okay) {
        tags.removeAll([UserTag.loved, UserTag.disliked]);
      } else if (tag == UserTag.disliked) {
        tags.removeAll([UserTag.loved, UserTag.okay]);
      }
    }
    await _repo.saveProgress(current.copyWith(tags: tags));
    await _refresh();
  }


  Future<void> _saveNote() async {
    await _repo.saveProgress(
      _progress!.copyWith(personalNote: _noteController.text),
    );
    await _refresh();
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Not kaydedildi')));
    }
  }

  @override
  void dispose() {
    // Kaydedilmemiş not varsa sayfadan çıkarken otomatik kaydet
    final p = _progress;
    if (p != null && _noteController.text != p.personalNote) {
      unawaited(_repo.saveProgress(
        p.copyWith(personalNote: _noteController.text),
      ));
    }
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final universes = ref.watch(universesProvider).asData?.value;
    final progress = _progress;

    if (universes == null || progress == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final item = universes
        .expand((u) => u.items)
        .firstWhereOrNull((i) => i.id == widget.itemId);
    if (item == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Yapım bulunamadı')),
      );
    }

    final theme = Theme.of(context);
    final isMovie = item.type == MediaType.movie;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.title, overflow: TextOverflow.ellipsis),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(item.title, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  Chip(
                    avatar: Icon(isMovie ? Icons.movie_outlined : Icons.tv,
                        size: 18),
                    label: Text(isMovie ? 'Film' : 'Dizi'),
                  ),
                  Chip(
                    avatar: const Icon(Icons.calendar_month, size: 18),
                    label: Text(formatDate(item.releaseDate)),
                  ),
                  Chip(
                    avatar: const Icon(Icons.timeline, size: 18),
                    label: Text('Story #${item.storyOrder}'),
                  ),
                  if (item.runtimeMinutes != null)
                    Chip(
                      avatar: const Icon(Icons.schedule, size: 18),
                      label: Text('${item.runtimeMinutes} dk'),
                    ),
                  if (item.seasons != null)
                    Chip(
                      avatar: const Icon(Icons.layers_outlined, size: 18),
                      label: Text('${item.seasons} sezon'),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Text('Özet', style: theme.textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(item.synopsis.isEmpty
                  ? 'Bu yapım için özet eklenmemiş.'
                  : item.synopsis),
              const Divider(height: 32),

              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('İzlendi'),
                subtitle: progress.isWatched && progress.watchedAt != null
                    ? Text(formatDate(progress.watchedAt!.toLocal()))
                    : null,
                value: progress.isWatched,
                onChanged: _toggleWatched,
              ),
              const SizedBox(height: 8),

              Text('Etiketler', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final tag in UserTag.values)
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(tag.icon, size: 18, color: tag.color),
                      label: Text(tag.label),
                      selected: progress.tags.contains(tag),
                      onSelected: (_) => _toggleTag(tag),
                    ),
                ],
              ),
              const SizedBox(height: 20),

              Text('Kişisel notum', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _noteController,
                minLines: 4,
                maxLines: 10,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: 'Bu yapım hakkında ne düşünüyorsun?',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  onPressed: _noteDirty ? _saveNote : null,
                  icon: const Icon(Icons.save),
                  label: const Text('Notu Kaydet'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}