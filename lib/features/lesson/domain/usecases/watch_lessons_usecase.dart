import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/repository/lesson_repository.dart';

class WatchLessonsUseCase implements StreamUseCase<List<Lesson>, String> {
  const WatchLessonsUseCase(this._repository);

  final LessonRepository _repository;

  @override
  Stream<List<Lesson>> call(String categoryId) =>
      _repository.watchLessons(categoryId);
}
