import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/lesson/data/data_sources/lesson_remote_data_source.dart';
import 'package:deaflypedia_v2/features/lesson/data/repository/lesson_repository_impl.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_score.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

class MockLessonRemote extends Mock implements LessonRemoteDataSource {}

void main() {
  late MockLessonRemote remote;
  late LessonRepositoryImpl repository;
  final now = DateTime(2026, 12, 29, 10);
  const submission = LessonSubmission(
    categoryId: 'warna',
    lessonId: 'lesson_1',
    score: LessonScore(correct: 5, total: 5),
    isyaratCount: 3,
    nextLessonId: 'lesson_2',
  );

  setUp(() {
    remote = MockLessonRemote();
    repository = LessonRepositoryImpl(remote, now: () => now);
  });

  test('watchLessons menghitung status kunci', () {
    when(() => remote.watchLessons('warna')).thenAnswer(
      (_) =>
          Stream.value((lessons: tInfos, completed: const {'lesson_1': true})),
    );

    expect(
      repository.watchLessons('warna'),
      emits(isA<List<Object>>().having((l) => l.length, 'panjang', 3)),
    );
  });

  test('submitResult meneruskan waktu sekarang', () async {
    when(() => remote.submitResult(submission, now)).thenAnswer((_) async {});

    final result = await repository.submitResult(submission);

    expect(result, isA<Success<void>>());
    verify(() => remote.submitResult(submission, now)).called(1);
  });

  test('getLessonDetail memetakan exception ke failure', () async {
    when(() => remote.getLessonDetail('warna', 'lesson_9'))
        .thenThrow(const NotFoundException('Pelajaran tidak ditemukan'));

    final result = await repository.getLessonDetail(
      categoryId: 'warna',
      lessonId: 'lesson_9',
    );

    expect(
      result,
      isA<Fail<Object>>().having(
        (r) => r.failure,
        'failure',
        const NotFoundFailure('Pelajaran tidak ditemukan'),
      ),
    );
  });
}
