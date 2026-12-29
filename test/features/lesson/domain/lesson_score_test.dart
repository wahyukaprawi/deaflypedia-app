import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_score.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('xp 10 per jawaban benar', () {
    expect(const LessonScore(correct: 4, total: 5).xp, 40);
  });

  test('lulus mulai 80 persen', () {
    expect(const LessonScore(correct: 4, total: 5).percentage, 80);
    expect(const LessonScore(correct: 4, total: 5).passed, isTrue);
    expect(const LessonScore(correct: 3, total: 5).passed, isFalse);
  });

  test('persentase dibulatkan dan tanpa soal bernilai 0', () {
    expect(const LessonScore(correct: 2, total: 3).percentage, 67);
    expect(const LessonScore(correct: 0, total: 0).percentage, 0);
    expect(const LessonScore(correct: 0, total: 0).passed, isFalse);
  });
}
