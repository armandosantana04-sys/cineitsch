import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e301_cinemapedia/domain/datasources/comments_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/content_comment.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseCommentsDatasource extends CommentsDatasource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  FirebaseCommentsDatasource({
    required this.firestore,
    required this.auth,
  });

  CollectionReference<Map<String, dynamic>> _commentsCollection({
    required String mediaType,
    required int mediaId,
  }) {
    final contentKey = '${mediaType}_${mediaId}';
    return firestore
        .collection('content_comments')
        .doc(contentKey)
        .collection('comments');
  }

  @override
  Stream<List<ContentComment>> watchComments({
    required String mediaType,
    required int mediaId,
  }) {
    return _commentsCollection(mediaType: mediaType, mediaId: mediaId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            final timestamp = data['createdAt'] as Timestamp?;

            return ContentComment(
              id: doc.id,
              userId: data['userId'] as String? ?? '',
              userName: data['userName'] as String? ?? 'Usuario',
              text: data['text'] as String? ?? '',
              createdAt: timestamp?.toDate() ?? DateTime.now(),
            );
          }).toList(),
        );
  }

  @override
  Future<void> addComment({
    required String mediaType,
    required int mediaId,
    required String text,
  }) async {
    final user = auth.currentUser;
    if (user == null) {
      throw Exception('Debes iniciar sesión para comentar.');
    }

    final userName = user.displayName?.trim().isNotEmpty == true
        ? user.displayName!.trim()
        : (user.email?.split('@').first ?? 'Usuario');

    await _commentsCollection(mediaType: mediaType, mediaId: mediaId).add({
      'userId': user.uid,
      'userName': userName,
      'text': text.trim(),
      'mediaType': mediaType,
      'mediaId': mediaId,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
