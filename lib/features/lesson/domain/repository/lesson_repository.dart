import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_detail.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';

abstract interface class LessonRepository {
  Stream<List<Lesson>> watchLessons(String categoryId);

  Future<Result<LessonDetail>> getLessonDetail({
    required String categoryId,
    required String lessonId,
  });

  Future<Result<void>> submitResult(LessonSubmission submission);

  Future<Result<LessonInfo?>> getUnlockedLesson({
    required String categoryId,
    required String lessonId,
  });
}
