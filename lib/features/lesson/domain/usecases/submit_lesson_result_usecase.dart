import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';
import 'package:deaflypedia_v2/features/lesson/domain/repository/lesson_repository.dart';

class SubmitLessonResultUseCase implements UseCase<void, LessonSubmission> {
  const SubmitLessonResultUseCase(this._repository);

  final LessonRepository _repository;

  @override
  Future<Result<void>> call(LessonSubmission params) =>
      _repository.submitResult(params);
}
