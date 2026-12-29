import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/features/lesson/data/models/lesson_progress_write.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_score.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 12, 29, 15);
  final user = {
    'xp': 100,
    'streak': 2,
    'isyarat': 5,
    'lastActivityDate': Timestamp.fromDate(DateTime(2026, 12, 28)),
  };

  LessonSubmission submission({int correct = 5, String? next = 'lesson_2'}) =>
      LessonSubmission(
        categoryId: 'warna',
        lessonId: 'lesson_1',
        score: LessonScore(correct: correct, total: 5),
        isyaratCount: 3,
        nextLessonId: next,
      );

  test('lulus pertama: isyarat bertambah dan lesson berikutnya dibuka', () {
    final write = LessonProgressWrite.compute(
      user: user,
      currentProgress: {'isCompleted': false, 'score': 0},
      submission: submission(),
      today: today,
    );

    expect(write.user['xp'], 150);
    expect(write.user['streak'], 3);
    expect(write.user['isyarat'], 8);
    expect(
      write.user['lastActivityDate'],
      Timestamp.fromDate(DateTime(2026, 12, 29)),
    );
    expect(write.currentLesson['isCompleted'], isTrue);
    expect(write.currentLesson['score'], 100);
    expect(write.nextLesson, {
      'isLocked': false,
      'isCompleted': false,
      'score': 0,
    });
  });

  test('mengulang lesson selesai: tanpa isyarat dan unlock, skor terbaik', () {
    final write = LessonProgressWrite.compute(
      user: user,
      currentProgress: {'isCompleted': true, 'score': 100},
      submission: submission(correct: 2),
      today: today,
    );

    expect(write.user['xp'], 120);
    expect(write.user.containsKey('isyarat'), isFalse);
    expect(write.currentLesson['isCompleted'], isTrue);
    expect(write.currentLesson['score'], 100);
    expect(write.nextLesson, isNull);
  });

  test('tidak lulus tetap menambah xp dan streak', () {
    final write = LessonProgressWrite.compute(
      user: user,
      currentProgress: null,
      submission: submission(correct: 3),
      today: today,
    );

    expect(write.user['xp'], 130);
    expect(write.user['streak'], 3);
    expect(write.currentLesson['isCompleted'], isFalse);
    expect(write.currentLesson['score'], 60);
    expect(write.nextLesson, isNull);
  });

  test('lesson terakhir tidak membuka apa pun', () {
    final write = LessonProgressWrite.compute(
      user: user,
      currentProgress: null,
      submission: submission(next: null),
      today: today,
    );

    expect(write.user['isyarat'], 8);
    expect(write.nextLesson, isNull);
  });
}
