import 'package:bloc_test/bloc_test.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson_result/lesson_result_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'lesson_mocks.dart';

void main() {
  late MockGetNextLesson getNext;
  const ref = LessonRef(categoryId: 'warna', lessonId: 'lesson_2');

  setUpAll(
    () => registerFallbackValue(const LessonRef(categoryId: '', lessonId: '')),
  );

  setUp(() => getNext = MockGetNextLesson());

  blocTest<LessonResultCubit, LessonResultState>(
    'lesson berikutnya terbuka',
    setUp: () =>
        when(() => getNext(ref))
            .thenAnswer((_) async => Success<LessonInfo?>(tInfos[1])),
    build: () => LessonResultCubit(getNext),
    act: (cubit) =>
        cubit.openNextLesson(categoryId: 'warna', nextLessonId: 'lesson_2'),
    expect: () => [
      const LessonResultState(status: NextLessonStatus.loading),
      LessonResultState(status: NextLessonStatus.found, nextLesson: tInfos[1]),
    ],
  );

  blocTest<LessonResultCubit, LessonResultState>(
    'lesson berikutnya terkunci atau gagal dimuat',
    setUp: () =>
        when(() => getNext(ref))
            .thenAnswer((_) async => const Fail<LessonInfo?>(ServerFailure())),
    build: () => LessonResultCubit(getNext),
    act: (cubit) =>
        cubit.openNextLesson(categoryId: 'warna', nextLessonId: 'lesson_2'),
    expect: () => [
      const LessonResultState(status: NextLessonStatus.loading),
      const LessonResultState(status: NextLessonStatus.unavailable),
    ],
  );

  blocTest<LessonResultCubit, LessonResultState>(
    'tanpa lesson berikutnya langsung tidak tersedia',
    build: () => LessonResultCubit(getNext),
    act: (cubit) =>
        cubit.openNextLesson(categoryId: 'warna', nextLessonId: null),
    expect: () => [
      const LessonResultState(status: NextLessonStatus.unavailable),
    ],
    verify: (_) => verifyNever(() => getNext(any())),
  );
}
