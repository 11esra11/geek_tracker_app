import 'package:equatable/equatable.dart';

enum MediaType {
  movie,
  series;

  static MediaType fromString(String value) => MediaType.values.firstWhere(
        (e) => e.name == value,
        orElse: () => throw ArgumentError('Bilinmeyen MediaType: $value'),
      );
}

class MediaItem extends Equatable {
  final String id;
  final String universeId;
  final String title;
  final MediaType type;
  final DateTime releaseDate; // Yayın tarihi sırası için
  final int storyOrder; // Storyline (kronolojik) sıra için
  final String synopsis;
  final int? runtimeMinutes; // film süresi / dizi için bölüm süresi
  final int? seasons; // sadece diziler için
  final String? posterUrl;

  const MediaItem({
    required this.id,
    required this.universeId,
    required this.title,
    required this.type,
    required this.releaseDate,
    required this.storyOrder,
    required this.synopsis,
    this.runtimeMinutes,
    this.seasons,
    this.posterUrl,
  });

  factory MediaItem.fromJson(Map<String, dynamic> json, {String? universeId}) {
    return MediaItem(
      id: json['id'] as String,
      universeId: (json['universe_id'] as String?) ?? universeId!,
      title: json['title'] as String,
      type: MediaType.fromString(json['type'] as String),
      releaseDate: DateTime.parse(json['release_date'] as String),
      storyOrder: json['story_order'] as int,
      synopsis: (json['synopsis'] as String?) ?? '',
      runtimeMinutes: json['runtime_minutes'] as int?,
      seasons: json['seasons'] as int?,
      posterUrl: json['poster_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'universe_id': universeId,
        'title': title,
        'type': type.name,
        'release_date': releaseDate.toIso8601String().split('T').first,
        'story_order': storyOrder,
        'synopsis': synopsis,
        'runtime_minutes': runtimeMinutes,
        'seasons': seasons,
        'poster_url': posterUrl,
      };

  @override
  List<Object?> get props => [
        id,
        universeId,
        title,
        type,
        releaseDate,
        storyOrder,
        synopsis,
        runtimeMinutes,
        seasons,
        posterUrl,
      ];
}