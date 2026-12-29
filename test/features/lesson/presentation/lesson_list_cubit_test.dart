import 'package:bloc_test/bloc_test.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson_list/lesson_list_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'lesson_mocks.dart';

void main() {
  late MockWatchLessons watchLessons;

  setUp(() => watchLessons = MockWatchLessons());

  blocTest<LessonListCubit, LessonListState>(
    'memancarkan daftar lesson',
    setUp: () =>
        when(() => watchLessons('warna'))
            .thenAnswer((_) => Stream.value(tLessons)),
    build: () => LessonListCubit(watchLessons),
    act: (cubit) => cubit.start('warna'),
    expect: () => [const LessonListState(lessons: tLessons)],
  );

  blocTest<LessonListCubit, LessonListState>(
    'error stream menjadi pesan',
    setUp: () =>
        when(() => watchLessons('warna'))
            .thenAnswer((_) => Stream.error('offline')),
    build: () => LessonListCubit(watchLessons),
    act: (cubit) => cubit.start('warna'),
    expect: () => [
      const LessonListState(errorMessage: 'Terjadi kesalahan offline'),
    ],
  );
}
