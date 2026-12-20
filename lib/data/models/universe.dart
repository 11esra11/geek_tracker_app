import 'package:equatable/equatable.dart';
import 'media_item.dart';

class Universe extends Equatable {
  final String id;
  final String name;
  final String description;
  final String accentColorHex; // örn. "#E62429" -> UI temasında kullanılacak
  final String? coverUrl;
  final List<MediaItem> items;

  const Universe({
    required this.id,
    required this.name,
    this.description = '',
    this.accentColorHex = '#6200EE',
    this.coverUrl,
    this.items = const [],
  });

  // --- Basit türetilmiş değerler (detaylı istatistik sonraki adımda) ---
  int get totalCount => items.length;
  int get movieCount => items.where((i) => i.type == MediaType.movie).length;
  int get seriesCount => items.where((i) => i.type == MediaType.series).length;

  /// Storyline sırasına göre sıralı liste
  List<MediaItem> get byStoryOrder =>
      [...items]..sort((a, b) => a.storyOrder.compareTo(b.storyOrder));

  /// Yayın tarihine göre sıralı liste
  List<MediaItem> get byReleaseDate =>
      [...items]..sort((a, b) => a.releaseDate.compareTo(b.releaseDate));

  factory Universe.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as String;
    final rawItems = (json['items'] as List<dynamic>? ?? const []);
    return Universe(
      id: id,
      name: json['name'] as String,
      description: (json['description'] as String?) ?? '',
      accentColorHex: (json['accent_color'] as String?) ?? '#6200EE',
      coverUrl: json['cover_url'] as String?,
      items: rawItems
          .map((e) => MediaItem.fromJson(e as Map<String, dynamic>, universeId: id))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'accent_color': accentColorHex,
        'cover_url': coverUrl,
        'items': items.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [id, name, description, accentColorHex, coverUrl, items];
}