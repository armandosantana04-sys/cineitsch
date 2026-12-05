import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/presentation/providers/tv_shows/tv_shows_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tvShowsByGenreProvider = FutureProvider.family<List<TvShow>, int>((
  ref,
  genreId,
) {
  return ref.watch(tvShowsRepositoryProvider).getTvShowsByGenre(genreId);
});
