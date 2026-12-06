import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseAccountDeletionDatasource {
  FirebaseAccountDeletionDatasource(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> deleteUserData(String userId) async {
    // Eliminar favoritos de películas.
    await _deleteCollection(
      _firestore.collection('users').doc(userId).collection('favorites'),
    );

    // Eliminar favoritos de series.
    await _deleteCollection(
      _firestore.collection('users').doc(userId).collection('tv_favorites'),
    );

    // Buscar y eliminar únicamente los comentarios del usuario.
    final contentSnapshot = await _firestore
        .collection('content_comments')
        .get();

    for (final content in contentSnapshot.docs) {
      final commentsSnapshot = await content.reference
          .collection('comments')
          .where('userId', isEqualTo: userId)
          .get();

      await _deleteDocuments(
        commentsSnapshot.docs.map((doc) => doc.reference).toList(),
      );
    }
  }

  Future<void> _deleteCollection(
    CollectionReference<Map<String, dynamic>> collection,
  ) async {
    final snapshot = await collection.get();

    await _deleteDocuments(snapshot.docs.map((doc) => doc.reference).toList());
  }

  Future<void> _deleteDocuments(
    List<DocumentReference<Map<String, dynamic>>> references,
  ) async {
    const batchLimit = 450;

    for (var i = 0; i < references.length; i += batchLimit) {
      final end = (i + batchLimit < references.length)
          ? i + batchLimit
          : references.length;

      final batch = _firestore.batch();

      for (final reference in references.sublist(i, end)) {
        batch.delete(reference);
      }

      await batch.commit();
    }
  }
}
