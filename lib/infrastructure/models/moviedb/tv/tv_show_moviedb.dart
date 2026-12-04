
class TvShowMovieDB {
  final bool adult;
  final String backdropPath;
  final List<int> genreIds;
  final int id;
  final String originalLanguage;
  final String originalName;
  final String overview;
  final double popularity;
  final String posterPath;
  final DateTime firstAirDate;
  final String name;
  final double voteAverage;
  final int voteCount;

  TvShowMovieDB({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalName,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.firstAirDate,
    required this.name,
    required this.voteAverage,
    required this.voteCount,
  });

  factory TvShowMovieDB.fromJson(Map<String, dynamic> json) =>
      TvShowMovieDB(
        adult: json['adult'] ?? false,
        backdropPath: json['backdrop_path'] ?? '',
        genreIds: List<int>.from(json['genre_ids'] ?? []),
        id: json['id'],
        originalLanguage: json['original_language'] ?? '',
        originalName: json['original_name'] ?? '',
        overview: json['overview'] ?? '',
        popularity: (json['popularity'] ?? 0).toDouble(),
        posterPath: json['poster_path'] ?? '',
        firstAirDate:
            (json['first_air_date'] != null &&
                json['first_air_date'].toString().isNotEmpty)
            ? DateTime.parse(json['first_air_date'])
            : DateTime.now(),
        name: json['name'] ?? '',
        voteAverage: (json['vote_average'] ?? 0).toDouble(),
        voteCount: json['vote_count'] ?? 0,
      );

  Map<String, dynamic> toJson() => {
    'adult': adult,
    'backdrop_path': backdropPath,
    'genre_ids': genreIds,
    'id': id,
    'original_language': originalLanguage,
    'original_name': originalName,
    'overview': overview,
    'popularity': popularity,
    'poster_path': posterPath,
    'first_air_date':
        '${firstAirDate.year.toString().padLeft(4, '0')}-'
        '${firstAirDate.month.toString().padLeft(2, '0')}-'
        '${firstAirDate.day.toString().padLeft(2, '0')}',
    'name': name,
    'vote_average': voteAverage,
    'vote_count': voteCount,
  };
}
