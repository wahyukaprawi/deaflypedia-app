import 'package:equatable/equatable.dart';

class LessonArgs extends Equatable {
  const LessonArgs({
    required this.categoryId,
    required this.lessonId,
    required this.lessonTitle,
  });

  final String categoryId;
  final String lessonId;
  final String lessonTitle;

  @override
  List<Object?> get props => [categoryId, lessonId, lessonTitle];
}

class LessonResultArgs extends Equatable {
  const LessonResultArgs({
    required this.lesson,
    required this.correct,
    required this.total,
    required this.nextLessonId,
  });

  final LessonArgs lesson;
  final int correct;
  final int total;
  final String? nextLessonId;

  bool get isLastLesson => nextLessonId == null;

  @override
  List<Object?> get props => [lesson, correct, total, nextLessonId];
}
