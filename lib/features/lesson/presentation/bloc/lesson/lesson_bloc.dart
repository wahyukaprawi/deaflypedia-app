import 'dart:async';

import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_detail.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_score.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/matching_board.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/submit_lesson_result_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'lesson_event.dart';
part 'lesson_state.dart';

typedef Ticker = Stream<int> Function(int seconds);

Stream<int> _defaultTicker(int seconds) => Stream.periodic(
  const Duration(seconds: 1),
  (tick) => seconds - tick - 1,
).take(seconds);

class LessonBloc extends Bloc<LessonEvent, LessonState> {
  LessonBloc({
    required this._lesson,
    required this._getLessonDetail,
    required this._submitLessonResult,
    this._ticker = _defaultTicker,
  }) : super(const LessonState()) {
    on<LessonStarted>(_onStarted);
    on<LessonOptionSelected>(_onOptionSelected);
    on<LessonBlankSelected>(_onBlankSelected);
    on<LessonInputChanged>(_onInputChanged);
    on<LessonMatchTopTapped>(_onMatchTopTapped);
    on<LessonMatchBottomTapped>(_onMatchBottomTapped);
    on<LessonAnswerChecked>(_onAnswerChecked);
    on<LessonNextPressed>(_onNextPressed);
    on<_LessonTimerTicked>(_onTimerTicked);
  }

  static const int secondsPerQuiz = 30;

  final LessonRef _lesson;
  final GetLessonDetailUseCase _getLessonDetail;
  final SubmitLessonResultUseCase _submitLessonResult;
  final Ticker _ticker;
  StreamSubscription<int>? _timer;

  bool get _canAnswer =>
      state.status == LessonStatus.ready && !state.hasAnswered;

  Future<void> _onStarted(
    LessonStarted event,
    Emitter<LessonState> emit,
  ) async {
    final result = await _getLessonDetail(_lesson);
    result.when(
      success: (detail) {
        emit(LessonState(status: LessonStatus.ready, detail: detail));
        _restartTimer();
      },
      failure: (failure) => emit(
        LessonState(
          status: LessonStatus.failure,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  void _onOptionSelected(
    LessonOptionSelected event,
    Emitter<LessonState> emit,
  ) {
    if (!_canAnswer) return;
    emit(state.copyWith(answer: LessonAnswer(selectedOption: event.index)));
  }

  void _onBlankSelected(LessonBlankSelected event, Emitter<LessonState> emit) {
    if (!_canAnswer) return;
    emit(
      state.copyWith(
        answer: state.answer.copyWith(blankWord: () => event.word),
      ),
    );
  }

  void _onInputChanged(LessonInputChanged event, Emitter<LessonState> emit) {
    if (!_canAnswer) return;
    emit(state.copyWith(answer: state.answer.copyWith(input: event.text)));
  }

  void _onMatchTopTapped(
    LessonMatchTopTapped event,
    Emitter<LessonState> emit,
  ) {
    if (!_canAnswer) return;
    emit(
      state.copyWith(
        answer: state.answer.copyWith(
          board: state.answer.board.tapTop(event.index),
        ),
      ),
    );
  }

  void _onMatchBottomTapped(
    LessonMatchBottomTapped event,
    Emitter<LessonState> emit,
  ) {
    if (!_canAnswer) return;
    emit(
      state.copyWith(
        answer: state.answer.copyWith(
          board: state.answer.board.tapBottom(event.index),
        ),
      ),
    );
  }

  void _onAnswerChecked(LessonAnswerChecked event, Emitter<LessonState> emit) {
    if (!_canAnswer || !state.canCheck) return;
    final answer = state.answer;
    final correct = switch (state.current) {
      final ChoiceQuiz quiz => quiz.isCorrect(answer.selectedOption),
      final MatchingQuiz quiz => quiz.isCorrect(answer.board.allMatches),
      final MissingWordQuiz quiz => quiz.isCorrect(answer.blankWord),
      final InputWordQuiz quiz => quiz.isCorrect(answer.input),
      VocabularyContent() || null => false,
    };
    _reveal(emit, correct: correct);
  }

  void _onTimerTicked(_LessonTimerTicked event, Emitter<LessonState> emit) {
    if (!_canAnswer || !state.isQuiz) return;
    if (event.timeLeft > 0) {
      emit(state.copyWith(timeLeft: event.timeLeft));
      return;
    }
    final answer = state.answer;
    emit(
      state.copyWith(
        timeLeft: 0,
        answer: LessonAnswer(
          blankWord: answer.blankWord,
          input: answer.input,
          board: answer.board,
        ),
      ),
    );
    _reveal(emit, correct: false);
  }

  void _reveal(Emitter<LessonState> emit, {required bool correct}) {
    _timer?.cancel();
    emit(
      state.copyWith(
        hasAnswered: true,
        isCorrect: correct,
        correctCount: state.correctCount + (correct ? 1 : 0),
      ),
    );
  }

  Future<void> _onNextPressed(
    LessonNextPressed event,
    Emitter<LessonState> emit,
  ) async {
    final detail = state.detail;
    if (detail == null) return;
    if (state.status == LessonStatus.submitting) return;
    if (state.isQuiz && !state.hasAnswered) return;

    if (!state.isLast) {
      emit(
        LessonState(
          status: LessonStatus.ready,
          detail: detail,
          index: state.index + 1,
          correctCount: state.correctCount,
        ),
      );
      _restartTimer();
      return;
    }

    emit(
      state.copyWith(status: LessonStatus.submitting, errorMessage: () => null),
    );
    final result = await _submitLessonResult(
      LessonSubmission(
        categoryId: detail.categoryId,
        lessonId: detail.lessonId,
        score: state.score,
        isyaratCount: detail.isyaratCount,
        nextLessonId: detail.nextLessonId,
      ),
    );
    result.when(
      success: (_) => emit(state.copyWith(status: LessonStatus.completed)),
      failure: (failure) => emit(
        state.copyWith(
          status: LessonStatus.submitFailed,
          errorMessage: () => failure.message,
        ),
      ),
    );
  }

  void _restartTimer() {
    _timer?.cancel();
    _timer = null;
    if (!state.isQuiz) return;
    _timer = _ticker(secondsPerQuiz)
        .listen((timeLeft) => add(_LessonTimerTicked(timeLeft)));
  }

  @override
  Future<void> close() async {
    await _timer?.cancel();
    return super.close();
  }
}
