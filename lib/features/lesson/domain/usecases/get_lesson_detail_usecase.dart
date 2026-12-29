import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_detail.dart';
import 'package:deaflypedia_v2/features/lesson/domain/repository/lesson_repository.dart';
import 'package:equatable/equatable.dart';

class LessonRef extends Equatable {
  const LessonRef({required this.categoryId, required this.lessonId});

  final String categoryId;
  final String lessonId;

  @override
  List<Object?> get props => [categoryId, lessonId];
}

class GetLessonDetailUseCase implements UseCase<LessonDetail, LessonRef> {
  const GetLessonDetailUseCase(this._repository);

  final LessonRepository _repository;

  @override
  Future<Result<LessonDetail>> call(LessonRef params) =>
      _repository.getLessonDetail(
        categoryId: params.categoryId,
        lessonId: params.lessonId,
      );
}
