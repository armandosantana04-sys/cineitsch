import 'package:e301_cinemapedia/infrastructure/datasources/search_moviedb_datasource.dart';
import 'package:e301_cinemapedia/infrastructure/respositories/search_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchRepositoryProvider = Provider((ref) {
  return SearchRepositoryImpl(SearchMoviedbDatasource());
});
