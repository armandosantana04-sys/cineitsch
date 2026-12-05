import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e301_cinemapedia/domain/entities/content_comment.dart';
import 'package:e301_cinemapedia/domain/repositories/comments_repository.dart';
import 'package:e301_cinemapedia/infrastructure/datasources/firebase_comments_datasource.dart';
import 'package:e301_cinemapedia/infrastructure/respositories/comments_repository_impl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final commentsRepositoryProvider = Provider<CommentsRepository>((ref) {
  final datasource = FirebaseCommentsDatasource(
    firestore: FirebaseFirestore.instance,
    auth: FirebaseAuth.instance,
  );

  return CommentsRepositoryImpl(datasource);
});

final contentCommentsProvider =
    StreamProvider.family<List<ContentComment>, String>((ref, contentKey) {
  final parts = contentKey.split('_');
  if (parts.length != 2) return Stream.value([]);

  final mediaId = int.tryParse(parts[1]);
  if (mediaId == null) return Stream.value([]);

  return ref.watch(commentsRepositoryProvider).watchComments(
        mediaType: parts[0],
        mediaId: mediaId,
      );
});
