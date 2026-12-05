import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/infrastructure/models/moviedb/tv/tv_show_details.dart';
import 'package:e301_cinemapedia/infrastructure/models/moviedb/tv/tv_show_moviedb.dart';

class TvShowMapper {
  static const String _placeholder =
      'https://st4.depositphotos.com/14953852/22772/v/450/depositphotos_227724992-stock-illustration-image-available-icon-flat-vector.jpg';

  static TvShow tvShowDbToEntity(TvShowMovieDB tvShow) => TvShow(
    adult: tvShow.adult,
    backdropPath: tvShow.backdropPath.isNotEmpty
        ? 'https://image.tmdb.org/t/p/w500${tvShow.backdropPath}'
        : _placeholder,
    genreIds: tvShow.genreIds.map((e) => e.toString()).toList(),
    id: tvShow.id,
    originalLanguage: tvShow.originalLanguage,
    originalName: tvShow.originalName,
    overview: tvShow.overview,
    popularity: tvShow.popularity,
    posterPath: tvShow.posterPath.isNotEmpty
        ? 'https://image.tmdb.org/t/p/w500${tvShow.posterPath}'
        : _placeholder,
    firstAirDate: tvShow.firstAirDate,
    name: tvShow.name,
    voteAverage: tvShow.voteAverage,
    voteCount: tvShow.voteCount,
  );

  static TvShow tvShowDetailsToEntity(TvShowDetails tvShow) => TvShow(
    adult: tvShow.adult,
    backdropPath: tvShow.backdropPath.isNotEmpty
        ? 'https://image.tmdb.org/t/p/w500${tvShow.backdropPath}'
        : _placeholder,
    genreIds: tvShow.genres.map((e) => e.name.toString()).toList(),
    id: tvShow.id,
    originalLanguage: tvShow.originalLanguage,
    originalName: tvShow.originalName,
    overview: tvShow.overview,
    popularity: tvShow.popularity,
    posterPath: tvShow.posterPath.isNotEmpty
        ? 'https://image.tmdb.org/t/p/w500${tvShow.posterPath}'
        : _placeholder,
    firstAirDate: tvShow.firstAirDate,
    name: tvShow.name,
    voteAverage: tvShow.voteAverage,
    voteCount: tvShow.voteCount,
  );
}
