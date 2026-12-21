import 'package:equatable/equatable.dart';

enum UserTag {
  loved, // Sevdim
  okay, // İdare Eder
  disliked, // Sevmedim
  skippable, // Story İçin Gereksiz
  standalone; // Bağımsız Yapım

  /// Sevdim / İdare Eder / Sevmedim birbirini dışlar.
  bool get isRating =>
      this == UserTag.loved || this == UserTag.okay || this == UserTag.disliked;

  static UserTag fromString(String value) =>
      UserTag.values.firstWhere((e) => e.name == value);
}

class UserProgress extends Equatable {
  final String mediaItemId;
  final bool isWatched;
  final DateTime? watchedAt;
  final Set<UserTag> tags;
  final String personalNote;
  final DateTime updatedAt; // senkronizasyon çözümü için (last-write-wins)

  const UserProgress({
    required this.mediaItemId,
    this.isWatched = false,
    this.watchedAt,
    this.tags = const {},
    this.personalNote = '',
    required this.updatedAt,
  });

  /// Henüz hiç dokunulmamış bir yapım için varsayılan durum
  factory UserProgress.initial(String mediaItemId) =>
      UserProgress(mediaItemId: mediaItemId, updatedAt: DateTime.now().toUtc());

  UserProgress copyWith({
    bool? isWatched,
    DateTime? watchedAt,
    bool clearWatchedAt = false,
    Set<UserTag>? tags,
    String? personalNote,
  }) {
    return UserProgress(
      mediaItemId: mediaItemId,
      isWatched: isWatched ?? this.isWatched,
      watchedAt: clearWatchedAt ? null : (watchedAt ?? this.watchedAt),
      tags: tags ?? this.tags,
      personalNote: personalNote ?? this.personalNote,
      updatedAt: DateTime.now().toUtc(), // her değişiklikte güncellenir
    );
  }

  factory UserProgress.fromJson(Map<String, dynamic> json) => UserProgress(
        mediaItemId: json['media_item_id'] as String,
        isWatched: (json['is_watched'] as bool?) ?? false,
        watchedAt: json['watched_at'] != null
            ? DateTime.parse(json['watched_at'] as String)
            : null,
        tags: ((json['tags'] as List<dynamic>?) ?? const [])
            .map((e) => UserTag.fromString(e as String))
            .toSet(),
        personalNote: (json['personal_note'] as String?) ?? '',
        updatedAt: DateTime.parse(json['updated_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'media_item_id': mediaItemId,
        'is_watched': isWatched,
        'watched_at': watchedAt?.toUtc().toIso8601String(),
        'tags': tags.map((e) => e.name).toList(),
        'personal_note': personalNote,
        'updated_at': updatedAt.toUtc().toIso8601String(),
      };

  @override
  List<Object?> get props =>
      [mediaItemId, isWatched, watchedAt, tags, personalNote, updatedAt];
}