import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/presentation/providers/tv_shows/tv_shows_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tvShowInfoProvider = FutureProvider.family<TvShow, String>((ref, id) {
  final repository = ref.watch(tvShowsRepositoryProvider);
  return repository.getTvShowById(id);
});
