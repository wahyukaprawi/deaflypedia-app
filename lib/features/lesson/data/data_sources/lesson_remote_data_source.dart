import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/constants/firestore_collections.dart';
import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:deaflypedia_v2/core/util/lesson_order.dart';
import 'package:deaflypedia_v2/features/lesson/data/models/lesson_content_parser.dart';
import 'package:deaflypedia_v2/features/lesson/data/models/lesson_progress_write.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_detail.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rxdart/rxdart.dart';

typedef LessonsSnapshot = ({
  List<LessonInfo> lessons,
  Map<String, bool> completed,
});

abstract interface class LessonRemoteDataSource {
  Stream<LessonsSnapshot> watchLessons(String categoryId);

  Future<LessonDetail> getLessonDetail(String categoryId, String lessonId);

  Future<void> submitResult(LessonSubmission submission, DateTime today);

  Future<LessonInfo?> getUnlockedLesson(String categoryId, String lessonId);
}

class LessonRemoteDataSourceImpl implements LessonRemoteDataSource {
  const LessonRemoteDataSourceImpl(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> get _userRef {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw const AuthException('Pengguna belum masuk.');
    return _firestore.collection(FirestoreCollections.users).doc(uid);
  }

  CollectionReference<Map<String, dynamic>> _lessonsRef(String categoryId) =>
      _firestore
          .collection(FirestoreCollections.categories)
          .doc(categoryId)
          .collection(FirestoreCollections.lessons);

  CollectionReference<Map<String, dynamic>> _progressRef(String categoryId) =>
      _userRef
          .collection(FirestoreCollections.progress)
          .doc(categoryId)
          .collection(FirestoreCollections.lessons);

  static LessonInfo _info(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const {};
    return LessonInfo(
      id: doc.id,
      title: data['lessonTitle'] as String? ?? 'Pelajaran',
      description: data['lessonDescription'] as String? ?? 'Deskripsi',
    );
  }

  @override
  Stream<LessonsSnapshot> watchLessons(String categoryId) => Rx.defer(
    () => Rx.combineLatest2(
      _lessonsRef(categoryId).snapshots(),
      _progressRef(categoryId).snapshots(),
      (lessons, progress) {
        final byId = {for (final doc in lessons.docs) doc.id: doc};
        return (
          lessons: [
            for (final id in sortLessonIds(byId.keys)) _info(byId[id]!),
          ],
          completed: {
            for (final doc in progress.docs)
              doc.id: doc.data()['isCompleted'] == true,
          },
        );
      },
    ),
  );

  @override
  Future<LessonDetail> getLessonDetail(
    String categoryId,
    String lessonId,
  ) async {
    final lessonsRef = _lessonsRef(categoryId);
    final (doc, all) = await (
      lessonsRef.doc(lessonId).get(),
      lessonsRef.get(),
    ).wait;

    if (!doc.exists) {
      throw const NotFoundException('Pelajaran tidak ditemukan');
    }
    final data = doc.data();
    if (data == null || !data.containsKey('content')) {
      throw const ServerException('Tidak tersedia konten dalam pelajaran ini');
    }
    final content = data['content'];
    if (content is! List) {
      throw const ServerException('Format konten tidak valid');
    }

    final contents = [
      for (final item in content)
        if (item is Map<String, dynamic>) ?LessonContentParser.parse(item),
    ];
    if (!contents.any((c) => c is QuizContent)) {
      throw const ServerException('Tidak ada pelajaran ditemukan');
    }

    final ids = sortLessonIds(all.docs.map((d) => d.id));
    final index = ids.indexOf(lessonId);
    return LessonDetail(
      categoryId: categoryId,
      lessonId: lessonId,
      contents: contents,
      nextLessonId: index >= 0 && index < ids.length - 1
          ? ids[index + 1]
          : null,
    );
  }

  @override
  Future<void> submitResult(LessonSubmission submission, DateTime today) {
    final userRef = _userRef;
    final progressRef = _progressRef(submission.categoryId);
    final currentRef = progressRef.doc(submission.lessonId);

    return _firestore.runTransaction((transaction) async {
      final user = await transaction.get(userRef);
      final current = await transaction.get(currentRef);
      final userData = user.data();
      if (userData == null) {
        throw const NotFoundException('Data pengguna tidak ditemukan.');
      }

      final write = LessonProgressWrite.compute(
        user: userData,
        currentProgress: current.data(),
        submission: submission,
        today: today,
      );

      transaction
        ..set(currentRef, write.currentLesson, SetOptions(merge: true))
        ..update(userRef, write.user);
      final nextId = submission.nextLessonId;
      if (write.nextLesson != null && nextId != null) {
        transaction.set(
          progressRef.doc(nextId),
          write.nextLesson!,
          SetOptions(merge: true),
        );
      }
    });
  }

  @override
  Future<LessonInfo?> getUnlockedLesson(
    String categoryId,
    String lessonId,
  ) async {
    final progress = await _progressRef(categoryId).doc(lessonId).get();
    if (!progress.exists || (progress.data()?['isLocked'] ?? true) == true) {
      return null;
    }
    final lesson = await _lessonsRef(categoryId).doc(lessonId).get();
    return lesson.exists ? _info(lesson) : null;
  }
}
