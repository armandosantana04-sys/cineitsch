import 'package:e301_cinemapedia/domain/entities/search_result.dart';

abstract class SearchRepository {
  Future<List<SearchResult>> searchMulti(String query);
}
