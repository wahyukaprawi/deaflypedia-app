part of 'lesson_bloc.dart';

enum LessonStatus {
  loading,
  failure,
  ready,
  submitting,
  submitFailed,
  completed,
}

final class LessonAnswer extends Equatable {
  const LessonAnswer({
    this.selectedOption,
    this.blankWord,
    this.input = '',
    this.board = const MatchingBoard(),
  });

  final int? selectedOption;
  final String? blankWord;
  final String input;
  final MatchingBoard board;

  LessonAnswer copyWith({
    int? selectedOption,
    String? Function()? blankWord,
    String? input,
    MatchingBoard? board,
  }) {
    return LessonAnswer(
      selectedOption: selectedOption ?? this.selectedOption,
      blankWord: blankWord != null ? blankWord() : this.blankWord,
      input: input ?? this.input,
      board: board ?? this.board,
    );
  }

  @override
  List<Object?> get props => [selectedOption, blankWord, input, board];
}

final class LessonState extends Equatable {
  const LessonState({
    this.status = LessonStatus.loading,
    this.detail,
    this.index = 0,
    this.correctCount = 0,
    this.answer = const LessonAnswer(),
    this.hasAnswered = false,
    this.isCorrect = false,
    this.timeLeft = LessonBloc.secondsPerQuiz,
    this.errorMessage,
  });

  final LessonStatus status;
  final LessonDetail? detail;
  final int index;
  final int correctCount;
  final LessonAnswer answer;
  final bool hasAnswered;
  final bool isCorrect;
  final int timeLeft;
  final String? errorMessage;

  List<LessonContent> get contents => detail?.contents ?? const [];

  LessonContent? get current =>
      index < contents.length ? contents[index] : null;

  bool get isQuiz => current is QuizContent;

  bool get isLast => index == contents.length - 1;

  double get progress => contents.isEmpty ? 0 : (index + 1) / contents.length;

  LessonScore get score =>
      LessonScore(correct: correctCount, total: detail?.quizCount ?? 0);

  bool get canCheck => switch (current) {
    ChoiceQuiz() => answer.selectedOption != null,
    MatchingQuiz() => answer.board.hasMatch,
    MissingWordQuiz() => answer.blankWord != null,
    InputWordQuiz() => answer.input.isNotEmpty,
    VocabularyContent() || null => false,
  };

  LessonState copyWith({
    LessonStatus? status,
    LessonDetail? detail,
    int? index,
    int? correctCount,
    LessonAnswer? answer,
    bool? hasAnswered,
    bool? isCorrect,
    int? timeLeft,
    String? Function()? errorMessage,
  }) {
    return LessonState(
      status: status ?? this.status,
      detail: detail ?? this.detail,
      index: index ?? this.index,
      correctCount: correctCount ?? this.correctCount,
      answer: answer ?? this.answer,
      hasAnswered: hasAnswered ?? this.hasAnswered,
      isCorrect: isCorrect ?? this.isCorrect,
      timeLeft: timeLeft ?? this.timeLeft,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    detail,
    index,
    correctCount,
    answer,
    hasAnswered,
    isCorrect,
    timeLeft,
    errorMessage,
  ];
}
