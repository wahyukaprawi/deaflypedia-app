import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/repository/lesson_repository.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';

class GetNextLessonUseCase implements UseCase<LessonInfo?, LessonRef> {
  const GetNextLessonUseCase(this._repository);

  final LessonRepository _repository;

  @override
  Future<Result<LessonInfo?>> call(LessonRef params) =>
      _repository.getUnlockedLesson(
        categoryId: params.categoryId,
        lessonId: params.lessonId,
      );
}
