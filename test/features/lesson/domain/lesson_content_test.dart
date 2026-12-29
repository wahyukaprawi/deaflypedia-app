import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  test('pilihan ganda membandingkan index', () {
    const quiz = TextChoiceQuiz(
      questionText: 'Apa ini?',
      correctIndex: 1,
      options: ['Ayah', 'Ibu'],
    );

    expect(quiz.isCorrect(1), isTrue);
    expect(quiz.isCorrect(0), isFalse);
    expect(quiz.isCorrect(null), isFalse);
    expect(quiz.correctText, 'Ibu');
  });

  test('kata rumpang membandingkan teks pilihan', () {
    const quiz = MissingWordQuiz(
      questionText: 'Lengkapi',
      phrase: 'Saya _____ ayah',
      options: ['sayang', 'benci'],
      correctIndex: 0,
    );

    expect(quiz.isCorrect('sayang'), isTrue);
    expect(quiz.isCorrect('benci'), isFalse);
    expect(quiz.isCorrect(null), isFalse);
  });

  test('ketik jawaban tidak peka huruf besar dan spasi', () {
    const quiz = InputWordQuiz(questionText: 'Ketik', correctAnswer: 'Ayah');

    expect(quiz.isCorrect('  aYAH '), isTrue);
    expect(quiz.isCorrect('ibu'), isFalse);
  });

  test('mencocokkan harus semua pasangan benar', () {
    expect(tMatching.isCorrect(const {0: 1, 1: 0}), isTrue);
    expect(tMatching.isCorrect(const {0: 0, 1: 1}), isFalse);
    expect(tMatching.isCorrect(const {0: 1}), isFalse);
  });
}
