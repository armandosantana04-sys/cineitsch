import 'package:dio/dio.dart';
import 'package:e301_cinemapedia/config/constants/environment.dart';
import 'package:e301_cinemapedia/domain/datasources/tv_shows_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/trailer.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/infrastructure/mappers/tv_show_mapper.dart';
import 'package:e301_cinemapedia/infrastructure/models/moviedb/tv/tv_show_details.dart';
import 'package:e301_cinemapedia/infrastructure/models/moviedb/tv/tv_show_moviedb.dart';

class TvShowsMoviedbDatasource extends TvShowsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  @override
  Future<List<TvShow>> getAiringToday({int page = 1}) async {
    final response = await dio.get(
      '/tv/airing_today',
      queryParameters: {'page': page},
    );
    return _jsonToTvShows(response.data);
  }

  @override
  Future<List<TvShow>> getOnTheAir({int page = 1}) async {
    final response = await dio.get(
      '/tv/on_the_air',
      queryParameters: {'page': page},
    );
    return _jsonToTvShows(response.data);
  }

  @override
  Future<List<TvShow>> getPopular({int page = 1}) async {
    final response = await dio.get(
      '/tv/popular',
      queryParameters: {'page': page},
    );
    return _jsonToTvShows(response.data);
  }

  @override
  Future<List<TvShow>> getTopRated({int page = 1}) async {
    final response = await dio.get(
      '/tv/top_rated',
      queryParameters: {'page': page},
    );
    return _jsonToTvShows(response.data);
  }

  @override
  Future<List<TvShow>> getTvShowsByGenre(int genreId, {int page = 1}) async {
    final response = await dio.get(
      '/discover/tv',
      queryParameters: {
        'with_genres': genreId,
        'sort_by': 'popularity.desc',
        'page': page,
      },
    );
    return _jsonToTvShows(response.data);
  }

  @override
  Future<List<TvShow>> getSuggestedTvShows({int page = 1}) async {
    final response = await dio.get(
      '/trending/tv/week',
      queryParameters: {'page': page},
    );
    return _jsonToTvShows(response.data);
  }

  List<TvShow> _jsonToTvShows(Map<String, dynamic> json) {
    final results = json['results'] as List;
    return results
        .map((tvShow) => TvShowMovieDB.fromJson(tvShow))
        .where((tvShow) => tvShow.posterPath.isNotEmpty)
        .map(TvShowMapper.tvShowDbToEntity)
        .toList();
  }

  @override
  Future<TvShow> getTvShowById(String id) async {
    final response = await dio.get('/tv/$id');

    if (response.statusCode != 200) {
      throw Exception('TV Show with id: $id not found');
    }

    final tvShowDetails = TvShowDetails.fromJson(response.data);
    return TvShowMapper.tvShowDetailsToEntity(tvShowDetails);
  }

  @override
  Future<List<Trailer>> getTvShowTrailers(String id) async {
    final response = await dio.get('/tv/$id/videos');
    return Trailer.fromResponse(response.data);
  }
}
