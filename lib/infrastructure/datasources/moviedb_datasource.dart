import 'package:dio/dio.dart';
import 'package:e301_cinemapedia/config/constants/environment.dart';
import 'package:e301_cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:e301_cinemapedia/domain/entities/trailer.dart';
import 'package:e301_cinemapedia/infrastructure/mappers/movie_mapper.dart';
import 'package:e301_cinemapedia/infrastructure/models/moviedb/movie_details.dart';
import 'package:e301_cinemapedia/infrastructure/models/moviedb/moviedb_response.dart';

class MoviedbDatasource extends MoviesDatasource {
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
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get(
      '/movie/now_playing',
      queryParameters: {'page': page},
    );
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
    final response = await dio.get(
      '/movie/popular',
      queryParameters: {'page': page},
    );
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    final response = await dio.get(
      '/movie/top_rated',
      queryParameters: {'page': page},
    );
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getUpcoming({int page = 1}) async {
    final response = await dio.get(
      '/movie/upcoming',
      queryParameters: {'page': page},
    );
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getMoviesByGenre(int genreId, {int page = 1}) async {
    final response = await dio.get(
      '/discover/movie',
      queryParameters: {
        'with_genres': genreId,
        'sort_by': 'popularity.desc',
        'page': page,
      },
    );
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getSuggestedMovies({int page = 1}) async {
    final response = await dio.get(
      '/trending/movie/week',
      queryParameters: {'page': page},
    );
    return _jsonToMovies(response.data);
  }

  List<Movie> _jsonToMovies(Map<String, dynamic> json) {
    final movieDBResponse = MovieDbResponse.fromJson(json);
    return movieDBResponse.results
        .where((movie) => movie.posterPath != 'no-poster')
        .map(MovieMapper.movieDbToEntity)
        .toList();
  }

  @override
  Future<Movie> getMovieById(String id) async {
    final response = await dio.get('/movie/$id');
    if (response.statusCode != 200) {
      throw Exception('Movie with id: $id not found');
    }

    final movieDetails = MovieDetails.fromJson(response.data);
    return MovieMapper.movieDetailsToEntity(movieDetails);
  }

  @override
  Future<List<Trailer>> getMovieTrailers(String id) async {
    final response = await dio.get('/movie/$id/videos');
    return Trailer.fromResponse(response.data);
  }
}
