import 'package:dio/dio.dart';
import 'package:e301_cinemapedia/config/constants/environment.dart';
import 'package:e301_cinemapedia/domain/datasources/search_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/search_result.dart';

class SearchMoviedbDatasource extends SearchDatasource {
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
  Future<List<SearchResult>> searchMulti(String query) async {
    final response = await dio.get(
      '/search/multi',
      queryParameters: {'query': query, 'include_adult': false},
    );

    final results = response.data['results'] as List<dynamic>;

    return results
        .where((item) {
          final mediaType = item['media_type'];
          return mediaType == 'movie' ||
              mediaType == 'tv' ||
              mediaType == 'person';
        })
        .map(
          (item) => SearchResult.fromJson(
            Map<String, dynamic>.from(item as Map),
          ),
        )
        .toList();
  }
}
