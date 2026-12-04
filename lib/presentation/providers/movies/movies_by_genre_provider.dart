import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:e301_cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final moviesByGenreProvider = FutureProvider.family<List<Movie>, int>((
  ref,
  genreId,
) {
  return ref.watch(movieRepositoryProvider).getMoviesByGenre(genreId);
});
