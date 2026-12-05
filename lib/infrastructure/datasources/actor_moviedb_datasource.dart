import 'package:dio/dio.dart';
import 'package:e301_cinemapedia/config/constants/environment.dart';
import 'package:e301_cinemapedia/domain/datasources/actors_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/actor.dart';
import 'package:e301_cinemapedia/domain/entities/actor_details.dart';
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

  @override
  Future<ActorDetails> getActorById(int actorId) async {
    final response = await dio.get('/person/$actorId');
    final data = Map<String, dynamic>.from(response.data as Map);
    const imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
    final profilePath = data['profile_path'] as String?;

    return ActorDetails(
      id: data['id'] as int,
      name: data['name'] as String? ?? 'Nombre no disponible',
      biography: data['biography'] as String? ?? '',
      knownForDepartment: data['known_for_department'] as String? ?? '',
      birthday: data['birthday'] as String?,
      deathday: data['deathday'] as String?,
      placeOfBirth: data['place_of_birth'] as String?,
      profilePath: profilePath == null ? null : '$imageBaseUrl$profilePath',
    );
  }
}
