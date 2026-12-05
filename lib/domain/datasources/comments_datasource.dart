import 'package:e301_cinemapedia/domain/entities/content_comment.dart';

abstract class CommentsDatasource {
  Stream<List<ContentComment>> watchComments({
    required String mediaType,
    required int mediaId,
  });

  Future<void> addComment({
    required String mediaType,
    required int mediaId,
    required String text,
  });
}
