import 'package:e301_cinemapedia/domain/datasources/actors_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/actor.dart';
import 'package:e301_cinemapedia/domain/entities/actor_details.dart';
import 'package:e301_cinemapedia/domain/repositories/actors_repository.dart';

class ActorRepositoryImpl extends ActorsRepository {
  final ActorsDatasource datasource;

  ActorRepositoryImpl(this.datasource);

  @override
  Future<List<Actor>> getActorsByMovie(String movieId) {
    return datasource.getActorsByMovie(movieId);
  }

  @override
  Future<List<Actor>> getActorsByTvShow(String tvShowId) {
    return datasource.getActorsByTvShow(tvShowId);
  }

  @override
  Future<ActorDetails> getActorById(int actorId) {
    return datasource.getActorById(actorId);
  }
}
