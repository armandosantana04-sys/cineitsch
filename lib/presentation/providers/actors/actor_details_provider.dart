import 'package:e301_cinemapedia/domain/entities/actor_details.dart';
import 'package:e301_cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorDetailsProvider = FutureProvider.family<ActorDetails, int>((
  ref,
  actorId,
) {
  final repository = ref.watch(actorsRepositoryProvider);
  return repository.getActorById(actorId);
});
