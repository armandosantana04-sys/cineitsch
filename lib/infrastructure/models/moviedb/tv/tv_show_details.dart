
class TvShowDetails {
  final bool adult;
  final String backdropPath;
  final List<String> createdBy;
  final List<GenreTv> genres;
  final String homepage;
  final int id;
  final List<String> originCountry;
  final String originalLanguage;
  final String originalName;
  final String overview;
  final double popularity;
  final String posterPath;
  final List<NetworkTv> networks;
  final int numberOfEpisodes;
  final int numberOfSeasons;
  final DateTime firstAirDate;
  final DateTime? lastAirDate;
  final String name;
  final List<SeasonTv> seasons;
  final String status;
  final String type;
  final double voteAverage;
  final int voteCount;

  TvShowDetails({
    required this.adult,
    required this.backdropPath,
    required this.createdBy,
    required this.genres,
    required this.homepage,
    required this.id,
    required this.originCountry,
    required this.originalLanguage,
    required this.originalName,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.networks,
    required this.numberOfEpisodes,
    required this.numberOfSeasons,
    required this.firstAirDate,
    required this.lastAirDate,
    required this.name,
    required this.seasons,
    required this.status,
    required this.type,
    required this.voteAverage,
    required this.voteCount,
  });

  factory TvShowDetails.fromJson(Map<String, dynamic> json) =>
      TvShowDetails(
        adult: json['adult'] ?? false,
        backdropPath: json['backdrop_path'] ?? '',
        createdBy: (json['created_by'] as List? ?? [])
            .map((e) => e['name'] as String? ?? '')
            .toList(),
        genres: (json['genres'] as List? ?? [])
            .map((e) => GenreTv.fromJson(e))
            .toList(),
        homepage: json['homepage'] ?? '',
        id: json['id'],
        originCountry: List<String>.from(json['origin_country'] ?? []),
        originalLanguage: json['original_language'] ?? '',
        originalName: json['original_name'] ?? '',
        overview: json['overview'] ?? '',
        popularity: (json['popularity'] ?? 0).toDouble(),
        posterPath: json['poster_path'] ?? '',
        networks: (json['networks'] as List? ?? [])
            .map((e) => NetworkTv.fromJson(e))
            .toList(),
        numberOfEpisodes: json['number_of_episodes'] ?? 0,
        numberOfSeasons: json['number_of_seasons'] ?? 0,
        firstAirDate: json['first_air_date'] != null &&
                json['first_air_date'].toString().isNotEmpty
            ? DateTime.parse(json['first_air_date'])
            : DateTime.now(),
        lastAirDate: json['last_air_date'] != null &&
                json['last_air_date'].toString().isNotEmpty
            ? DateTime.parse(json['last_air_date'])
            : null,
        name: json['name'] ?? '',
        seasons: (json['seasons'] as List? ?? [])
            .map((e) => SeasonTv.fromJson(e))
            .toList(),
        status: json['status'] ?? '',
        type: json['type'] ?? '',
        voteAverage: (json['vote_average'] ?? 0).toDouble(),
        voteCount: json['vote_count'] ?? 0,
      );
}

class GenreTv {
  final int id;
  final String name;

  GenreTv({required this.id, required this.name});

  factory GenreTv.fromJson(Map<String, dynamic> json) =>
      GenreTv(id: json['id'], name: json['name'] ?? '');
}

class NetworkTv {
  final int id;
  final String name;
  final String logoPath;
  final String originCountry;

  NetworkTv({
    required this.id,
    required this.name,
    required this.logoPath,
    required this.originCountry,
  });

  factory NetworkTv.fromJson(Map<String, dynamic> json) => NetworkTv(
    id: json['id'],
    name: json['name'] ?? '',
    logoPath: json['logo_path'] ?? '',
    originCountry: json['origin_country'] ?? '',
  );
}

class SeasonTv {
  final int id;
  final String name;
  final String overview;
  final String posterPath;
  final int seasonNumber;
  final int episodeCount;
  final DateTime? airDate;

  SeasonTv({
    required this.id,
    required this.name,
    required this.overview,
    required this.posterPath,
    required this.seasonNumber,
    required this.episodeCount,
    required this.airDate,
  });

  factory SeasonTv.fromJson(Map<String, dynamic> json) => SeasonTv(
    id: json['id'],
    name: json['name'] ?? '',
    overview: json['overview'] ?? '',
    posterPath: json['poster_path'] ?? '',
    seasonNumber: json['season_number'] ?? 0,
    episodeCount: json['episode_count'] ?? 0,
    airDate: json['air_date'] != null &&
            json['air_date'].toString().isNotEmpty
        ? DateTime.parse(json['air_date'])
        : null,
  );
}
