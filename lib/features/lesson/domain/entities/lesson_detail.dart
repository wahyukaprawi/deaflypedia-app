import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:equatable/equatable.dart';

class LessonDetail extends Equatable {
  const LessonDetail({
    required this.categoryId,
    required this.lessonId,
    required this.contents,
    required this.nextLessonId,
  });

  final String categoryId;
  final String lessonId;
  final List<LessonContent> contents;
  final String? nextLessonId;

  bool get isLastLesson => nextLessonId == null;

  int get isyaratCount => contents.whereType<VocabularyContent>().length;

  int get quizCount => contents.whereType<QuizContent>().length;

  @override
  List<Object?> get props => [categoryId, lessonId, contents, nextLessonId];
}
