import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:e301_cinemapedia/domain/entities/trailer.dart';

abstract class MoviesDatasource {
  Future<List<Movie>> getNowPlaying({int page = 1});

  Future<List<Movie>> getPopular({int page = 1});

  Future<List<Movie>> getTopRated({int page = 1});

  Future<List<Movie>> getUpcoming({int page = 1});

  Future<List<Movie>> getMoviesByGenre(int genreId, {int page = 1});

  Future<List<Movie>> getSuggestedMovies({int page = 1});

  Future<Movie> getMovieById(String id);

  Future<List<Trailer>> getMovieTrailers(String id);
}
