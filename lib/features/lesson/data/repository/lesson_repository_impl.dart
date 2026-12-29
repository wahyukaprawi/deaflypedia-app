import 'package:deaflypedia_v2/core/error/guard.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/lesson/data/data_sources/lesson_remote_data_source.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_detail.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';
import 'package:deaflypedia_v2/features/lesson/domain/repository/lesson_repository.dart';

class LessonRepositoryImpl implements LessonRepository {
  LessonRepositoryImpl(this._remote, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final LessonRemoteDataSource _remote;
  final DateTime Function() _now;

  @override
  Stream<List<Lesson>> watchLessons(String categoryId) => _remote
      .watchLessons(categoryId)
      .map((s) => Lesson.buildAll(s.lessons, s.completed));

  @override
  Future<Result<LessonDetail>> getLessonDetail({
    required String categoryId,
    required String lessonId,
  }) => guard(() => _remote.getLessonDetail(categoryId, lessonId));

  @override
  Future<Result<void>> submitResult(LessonSubmission submission) =>
      guard(() => _remote.submitResult(submission, _now()));

  @override
  Future<Result<LessonInfo?>> getUnlockedLesson({
    required String categoryId,
    required String lessonId,
  }) => guard(() => _remote.getUnlockedLesson(categoryId, lessonId));
}
