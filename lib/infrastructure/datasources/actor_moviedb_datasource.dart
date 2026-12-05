import 'package:dio/dio.dart';
import 'package:e301_cinemapedia/config/constants/environment.dart';
import 'package:e301_cinemapedia/domain/datasources/actors_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/actor.dart';
import 'package:e301_cinemapedia/infrastructure/mappers/actor_mapper.dart';
import 'package:e301_cinemapedia/infrastructure/models/moviedb/credits_response.dart';

class ActorMoviedbDatasource extends ActorsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  Future<List<Actor>> _getCast(String endpoint) async {
    final response = await dio.get(endpoint);
    final castResponse = CreditsResponse.fromJson(response.data);
    return castResponse.cast
        .map((cast) => ActorMapper.castToEntity(cast))
        .toList();
  }

  @override
  Future<List<Actor>> getActorsByMovie(String movieId) {
    return _getCast('/movie/$movieId/credits');
  }

  @override
  Future<List<Actor>> getActorsByTvShow(String tvShowId) {
    return _getCast('/tv/$tvShowId/credits');
  }
}
