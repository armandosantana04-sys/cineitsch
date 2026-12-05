class SearchResult {
  final int id;
  final String mediaType;
  final String title;
  final String overview;
  final String posterPath;
  final String profilePath;

  const SearchResult({
    required this.id,
    required this.mediaType,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.profilePath,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    const imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
    const placeholder =
        'https://st4.depositphotos.com/14953852/22772/v/450/depositphotos_227724992-stock-illustration-image-available-icon-flat-vector.jpg';

    final mediaType = json['media_type'] as String? ?? '';
    final name = mediaType == 'person'
        ? json['name'] as String? ?? ''
        : json['title'] as String? ?? json['name'] as String? ?? '';

    final poster = json['poster_path'] as String?;
    final profile = json['profile_path'] as String?;

    return SearchResult(
      id: json['id'] as int,
      mediaType: mediaType,
      title: name,
      overview: json['overview'] as String? ?? '',
      posterPath: poster != null ? '$imageBaseUrl$poster' : placeholder,
      profilePath: profile != null ? '$imageBaseUrl$profile' : placeholder,
    );
  }
}
