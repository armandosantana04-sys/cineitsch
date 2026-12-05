class Trailer {
  final String id;
  final String name;
  final String key;
  final String site;
  final String type;
  final bool official;
  final String languageCode;

  const Trailer({
    required this.id,
    required this.name,
    required this.key,
    required this.site,
    required this.type,
    required this.official,
    required this.languageCode,
  });

  factory Trailer.fromJson(Map<String, dynamic> json) => Trailer(
        id: json['id']?.toString() ?? '',
        name: json['name'] as String? ?? 'Tráiler',
        key: json['key'] as String? ?? '',
        site: json['site'] as String? ?? '',
        type: json['type'] as String? ?? '',
        official: json['official'] as bool? ?? false,
        languageCode: json['iso_639_1'] as String? ?? '',
      );

  static List<Trailer> fromResponse(Map<String, dynamic> json) {
    final trailers = (json['results'] as List? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(Trailer.fromJson)
        .where(
          (trailer) =>
              trailer.site.toLowerCase() == 'youtube' &&
              trailer.type.toLowerCase() == 'trailer' &&
              trailer.key.isNotEmpty,
        )
        .toList();

    trailers.sort((a, b) {
      final aSpanish = a.languageCode == 'es' || a.languageCode == 'es-MX';
      final bSpanish = b.languageCode == 'es' || b.languageCode == 'es-MX';
      if (aSpanish != bSpanish) return aSpanish ? -1 : 1;
      if (a.official != b.official) return a.official ? -1 : 1;
      return 0;
    });

    return trailers;
  }
}
