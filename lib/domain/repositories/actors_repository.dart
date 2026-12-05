import 'package:e301_cinemapedia/domain/entities/actor.dart';
import 'package:e301_cinemapedia/domain/entities/actor_details.dart';

abstract class ActorsRepository {
  Future<List<Actor>> getActorsByMovie(String movieId);
  Future<List<Actor>> getActorsByTvShow(String tvShowId);
  Future<ActorDetails> getActorById(int actorId);
}
