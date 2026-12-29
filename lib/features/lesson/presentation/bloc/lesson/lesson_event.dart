part of 'lesson_bloc.dart';

sealed class LessonEvent extends Equatable {
  const LessonEvent();

  @override
  List<Object?> get props => [];
}

final class LessonStarted extends LessonEvent {
  const LessonStarted();
}

final class LessonOptionSelected extends LessonEvent {
  const LessonOptionSelected(this.index);

  final int index;

  @override
  List<Object?> get props => [index];
}

final class LessonBlankSelected extends LessonEvent {
  const LessonBlankSelected(this.word);

  final String? word;

  @override
  List<Object?> get props => [word];
}

final class LessonInputChanged extends LessonEvent {
  const LessonInputChanged(this.text);

  final String text;

  @override
  List<Object?> get props => [text];
}

final class LessonMatchTopTapped extends LessonEvent {
  const LessonMatchTopTapped(this.index);

  final int index;

  @override
  List<Object?> get props => [index];
}

final class LessonMatchBottomTapped extends LessonEvent {
  const LessonMatchBottomTapped(this.index);

  final int index;

  @override
  List<Object?> get props => [index];
}

final class LessonAnswerChecked extends LessonEvent {
  const LessonAnswerChecked();
}

final class LessonNextPressed extends LessonEvent {
  const LessonNextPressed();
}

final class _LessonTimerTicked extends LessonEvent {
  const _LessonTimerTicked(this.timeLeft);

  final int timeLeft;

  @override
  List<Object?> get props => [timeLeft];
}
