import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/widgets/media_widgets.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late SortMode _defaultSort;

  @override
  void initState() {
    super.initState();
    _defaultSort = loadDefaultSortMode(ref.read(sharedPreferencesProvider));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final entries =
        ref.watch(allEntriesProvider).asData?.value ?? const <MediaEntry>[];

    final universeCount = entries.map((e) => e.universe.id).toSet().length;
    final progressCount = entries.where((e) => e.progress != null).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Ayarlar'), centerTitle: false),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader('Varsayılan Sıralama',
                          icon: Icons.sort),
                      Text(
                        'Evren detay sayfaları bu sıralamayla açılır. '
                        'Sayfa içinden geçici olarak değiştirebilirsin.',
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 14),
                      SegmentedButton<SortMode>(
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
                        selected: {_defaultSort},
                        onSelectionChanged: (s) {
                          setState(() => _defaultSort = s.first);
                          ref
                              .read(sortModeProvider.notifier)
                              .setAsDefault(s.first);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader('Veri (Lokal)', icon: Icons.storage_outlined),
                      _InfoRow('Evren sayısı', '$universeCount'),
                      _InfoRow('Katalogdaki yapım', '${entries.length}'),
                      _InfoRow('Kayıtlı ilerleme/not', '$progressCount'),
                      const SizedBox(height: 8),
                      Text(
                        'Tüm veriler cihazındaki SQLite veritabanında saklanır.',
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text('Geek Tracker • Faz 1',
                    style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.outline)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value, style: Theme.of(context).textTheme.labelLarge),
        ],
      ),
    );
  }
}