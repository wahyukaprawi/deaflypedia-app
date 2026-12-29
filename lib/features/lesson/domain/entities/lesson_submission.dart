import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_score.dart';
import 'package:equatable/equatable.dart';

class LessonSubmission extends Equatable {
  const LessonSubmission({
    required this.categoryId,
    required this.lessonId,
    required this.score,
    required this.isyaratCount,
    required this.nextLessonId,
  });

  final String categoryId;
  final String lessonId;
  final LessonScore score;
  final int isyaratCount;
  final String? nextLessonId;

  @override
  List<Object?> get props => [
    categoryId,
    lessonId,
    score,
    isyaratCount,
    nextLessonId,
  ];
}
