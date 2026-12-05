import 'package:e301_cinemapedia/domain/entities/actor.dart';
import 'package:e301_cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tvShowCastProvider = FutureProvider.family<List<Actor>, String>((
  ref,
  id,
) {
  final repository = ref.watch(actorsRepositoryProvider);
  return repository.getActorsByTvShow(id);
});
