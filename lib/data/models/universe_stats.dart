import 'media_item.dart';
import 'universe.dart';
import 'user_progress.dart';

class UniverseStats {
  final int total;
  final int movies;
  final int series;
  final int watchedMovies;
  final int watchedSeries;

  const UniverseStats({
    required this.total,
    required this.movies,
    required this.series,
    required this.watchedMovies,
    required this.watchedSeries,
  });

  int get watched => watchedMovies + watchedSeries;
  double get completion => total == 0 ? 0 : watched / total;
  int get percent => (completion * 100).round();

  factory UniverseStats.compute(
    Universe universe,
    Map<String, UserProgress> progress,
  ) {
    var watchedMovies = 0;
    var watchedSeries = 0;
    for (final item in universe.items) {
      if (progress[item.id]?.isWatched ?? false) {
        item.type == MediaType.movie ? watchedMovies++ : watchedSeries++;
      }
    }
    return UniverseStats(
      total: universe.totalCount,
      movies: universe.movieCount,
      series: universe.seriesCount,
      watchedMovies: watchedMovies,
      watchedSeries: watchedSeries,
    );
  }
}