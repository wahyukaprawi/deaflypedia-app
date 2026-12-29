part of 'lesson_result_cubit.dart';

enum NextLessonStatus { idle, loading, found, unavailable }

final class LessonResultState extends Equatable {
  const LessonResultState({
    this.status = NextLessonStatus.idle,
    this.nextLesson,
  });

  final NextLessonStatus status;
  final LessonInfo? nextLesson;

  @override
  List<Object?> get props => [status, nextLesson];
}
