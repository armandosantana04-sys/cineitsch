import 'package:e301_cinemapedia/domain/datasources/comments_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/content_comment.dart';
import 'package:e301_cinemapedia/domain/repositories/comments_repository.dart';

class CommentsRepositoryImpl extends CommentsRepository {
  final CommentsDatasource datasource;

  CommentsRepositoryImpl(this.datasource);

  @override
  Stream<List<ContentComment>> watchComments({
    required String mediaType,
    required int mediaId,
  }) =>
      datasource.watchComments(mediaType: mediaType, mediaId: mediaId);

  @override
  Future<void> addComment({
    required String mediaType,
    required int mediaId,
    required String text,
  }) =>
      datasource.addComment(
        mediaType: mediaType,
        mediaId: mediaId,
        text: text,
      );
}
