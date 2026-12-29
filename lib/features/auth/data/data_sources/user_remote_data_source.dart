import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/constants/firestore_collections.dart';
import 'package:deaflypedia_v2/features/auth/data/models/user_model.dart';

abstract interface class UserRemoteDataSource {
  Future<void> createUserWithProgress(String uid, NewUserModel user);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  const UserRemoteDataSourceImpl(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<void> createUserWithProgress(String uid, NewUserModel user) async {
    final categories = await _firestore
        .collection(FirestoreCollections.categories)
        .get();

    final lessonIdsPerCategory = await Future.wait(
      categories.docs.map((category) async {
        final lessons = await category.reference
            .collection(FirestoreCollections.lessons)
            .get();
        return MapEntry(
          category.id,
          sortLessonIds(lessons.docs.map((doc) => doc.id)),
        );
      }),
    );

    final userRef = _firestore.collection(FirestoreCollections.users).doc(uid);
    final batch = _firestore.batch()..set(userRef, user.toFirestore());

    for (final MapEntry(key: categoryId, value: lessonIds)
        in lessonIdsPerCategory) {
      final progressRef = userRef
          .collection(FirestoreCollections.progress)
          .doc(categoryId);
      batch.set(progressRef, {'id': categoryId});

      for (final (index, lessonId) in lessonIds.indexed) {
        batch.set(
          progressRef.collection(FirestoreCollections.lessons).doc(lessonId),
          {
            'isCompleted': false,
            'isLocked': index != 0,
            'lastAccessed': null,
            'score': 0,
          },
        );
      }
    }

    await batch.commit();
  }
}

List<String> sortLessonIds(Iterable<String> ids) {
  int number(String id) =>
      int.tryParse(RegExp(r'(\d+)$').firstMatch(id)?.group(1) ?? '') ?? 0;
  return ids.toList()..sort((a, b) {
    final byNumber = number(a).compareTo(number(b));
    return byNumber != 0 ? byNumber : a.compareTo(b);
  });
}
