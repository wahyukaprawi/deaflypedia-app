part of 'lesson_list_cubit.dart';

final class LessonListState extends Equatable {
  const LessonListState({this.lessons, this.errorMessage});

  final List<Lesson>? lessons;
  final String? errorMessage;

  bool get isLoading => lessons == null && errorMessage == null;

  @override
  List<Object?> get props => [lessons, errorMessage];
}
