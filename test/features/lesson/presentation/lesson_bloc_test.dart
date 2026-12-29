import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_detail.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_score.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'lesson_mocks.dart';

void main() {
  late MockGetLessonDetail getDetail;
  late MockSubmitLessonResult submit;
  late StreamController<int> ticks;
  const ref = LessonRef(categoryId: 'warna', lessonId: 'lesson_1');

  setUpAll(() {
    registerFallbackValue(ref);
    registerFallbackValue(
      const LessonSubmission(
        categoryId: '',
        lessonId: '',
        score: LessonScore(correct: 0, total: 0),
        isyaratCount: 0,
        nextLessonId: null,
      ),
    );
  });

  setUp(() {
    getDetail = MockGetLessonDetail();
    submit = MockSubmitLessonResult();
    ticks = StreamController<int>.broadcast();
    when(() => getDetail(ref)).thenAnswer((_) async => Success(tDetail));
  });

  tearDown(() => ticks.close());

  LessonBloc build() => LessonBloc(
    lesson: ref,
    getLessonDetail: getDetail,
    submitLessonResult: submit,
    ticker: (_) => ticks.stream,
  );

  Future<LessonBloc> started() async {
    final bloc = build()..add(const LessonStarted());
    await bloc.stream.firstWhere((s) => s.status == LessonStatus.ready);
    return bloc;
  }

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('memuat konten dan mulai dari vocabulary tanpa timer', () async {
    final bloc = await started();

    expect(bloc.state.current, isA<VocabularyContent>());
    expect(bloc.state.isQuiz, isFalse);
    expect(ticks.hasListener, isFalse);
    await bloc.close();
  });

  blocTest<LessonBloc, LessonState>(
    'gagal memuat menampilkan pesan',
    setUp: () => when(() => getDetail(ref)).thenAnswer(
      (_) async => const Fail(NotFoundFailure('Pelajaran tidak ditemukan')),
    ),
    build: build,
    act: (bloc) => bloc.add(const LessonStarted()),
    expect: () => [
      const LessonState(
        status: LessonStatus.failure,
        errorMessage: 'Pelajaran tidak ditemukan',
      ),
    ],
  );

  test('jawaban benar menambah skor dan menghentikan timer', () async {
    final bloc = await started();
    bloc.add(const LessonNextPressed());
    await settle();
    expect(bloc.state.current, isA<TextChoiceQuiz>());
    expect(ticks.hasListener, isTrue);

    bloc
      ..add(const LessonOptionSelected(1))
      ..add(const LessonAnswerChecked());
    await settle();

    expect(bloc.state.hasAnswered, isTrue);
    expect(bloc.state.isCorrect, isTrue);
    expect(bloc.state.correctCount, 1);
    expect(ticks.hasListener, isFalse);

    bloc.add(const LessonOptionSelected(0));
    await settle();
    expect(bloc.state.answer.selectedOption, 1);
    await bloc.close();
  });

  test('cek tanpa jawaban diabaikan', () async {
    final bloc = await started();
    bloc
      ..add(const LessonNextPressed())
      ..add(const LessonAnswerChecked())
      ..add(const LessonNextPressed());
    await settle();

    expect(bloc.state.hasAnswered, isFalse);
    expect(bloc.state.index, 1);
    await bloc.close();
  });

  test('waktu habis dihitung salah walau sudah memilih', () async {
    final bloc = await started();
    bloc
      ..add(const LessonNextPressed())
      ..add(const LessonOptionSelected(1));
    await settle();

    ticks.add(12);
    await settle();
    expect(bloc.state.timeLeft, 12);

    ticks.add(0);
    await settle();
    expect(bloc.state.hasAnswered, isTrue);
    expect(bloc.state.isCorrect, isFalse);
    expect(bloc.state.answer.selectedOption, isNull);
    expect(bloc.state.correctCount, 0);
    await bloc.close();
  });

  test('menyelesaikan lesson mengirim skor dan isyarat', () async {
    when(() => submit(any())).thenAnswer((_) async => const Success(null));
    final bloc = await started();
    bloc
      ..add(const LessonNextPressed())
      ..add(const LessonOptionSelected(1))
      ..add(const LessonAnswerChecked())
      ..add(const LessonNextPressed())
      ..add(const LessonInputChanged('ibu'))
      ..add(const LessonAnswerChecked())
      ..add(const LessonNextPressed());
    await bloc.stream.firstWhere((s) => s.status == LessonStatus.completed);

    final submission =
        verify(() => submit(captureAny())).captured.single as LessonSubmission;
    expect(submission.score, const LessonScore(correct: 1, total: 2));
    expect(submission.isyaratCount, 1);
    expect(submission.nextLessonId, 'lesson_2');
    await bloc.close();
  });

  test('gagal menyimpan bisa dicoba lagi', () async {
    when(() => submit(any()))
        .thenAnswer((_) async => const Fail(NetworkFailure()));
    final bloc = await started();
    bloc
      ..add(const LessonNextPressed())
      ..add(const LessonOptionSelected(0))
      ..add(const LessonAnswerChecked())
      ..add(const LessonNextPressed())
      ..add(const LessonInputChanged('x'))
      ..add(const LessonAnswerChecked())
      ..add(const LessonNextPressed());
    await bloc.stream.firstWhere((s) => s.status == LessonStatus.submitFailed);
    expect(bloc.state.errorMessage, const NetworkFailure().message);

    when(() => submit(any())).thenAnswer((_) async => const Success(null));
    bloc.add(const LessonNextPressed());
    await bloc.stream.firstWhere((s) => s.status == LessonStatus.completed);
    await bloc.close();
  });

  test('matching memakai pasangan otomatis saat dicek', () async {
    when(() => getDetail(ref)).thenAnswer(
      (_) async => const Success(
        LessonDetail(
          categoryId: 'warna',
          lessonId: 'lesson_1',
          contents: [tMatching],
          nextLessonId: null,
        ),
      ),
    );
    final bloc = await started();
    bloc
      ..add(const LessonMatchTopTapped(0))
      ..add(const LessonMatchBottomTapped(1))
      ..add(const LessonAnswerChecked());
    await settle();

    expect(bloc.state.isCorrect, isTrue);
    await bloc.close();
  });
}
