import 'package:deaflypedia_v2/features/lesson/data/models/lesson_content_parser.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('vocabulary', () {
    final content = LessonContentParser.parse(const {
      'type': 'vocabulary',
      'contentTitle': 'Kosakata',
      'vocabularyText': 'Ayah',
      'gifUrl': 'a.mp4',
    });

    expect(
      content,
      const VocabularyContent(
        title: 'Kosakata',
        word: 'Ayah',
        videoUrl: 'a.mp4',
      ),
    );
  });

  test('quiz teks dan gif', () {
    expect(
      LessonContentParser.parse(const {
        'type': 'quiz',
        'questionText': 'Apa ini?',
        'options': ['Ayah', 'Ibu'],
        'correctOptionIndex': 1,
        'gifUrl': 'a.mp4',
      }),
      const TextChoiceQuiz(
        questionText: 'Apa ini?',
        correctIndex: 1,
        options: ['Ayah', 'Ibu'],
        videoUrl: 'a.mp4',
      ),
    );
    expect(
      LessonContentParser.parse(const {
        'type': 'gif_quiz',
        'questionText': 'Ayah',
        'options': [
          {'gifUrl': 'a.mp4', 'text': 'Ayah'},
          {'gifUrl': 'b.mp4', 'text': 'Ibu'},
        ],
        'correctOptionIndex': 0,
      }),
      const GifChoiceQuiz(
        questionText: 'Ayah',
        correctIndex: 0,
        options: [
          MediaOption(mediaUrl: 'a.mp4', text: 'Ayah'),
          MediaOption(mediaUrl: 'b.mp4', text: 'Ibu'),
        ],
      ),
    );
  });

  test('matching dengan key string', () {
    final content = LessonContentParser.parse(const {
      'type': 'gif_image_matching_quiz',
      'questionText': 'Cocokkan',
      'topItems': [
        {'gifUrl': 'a.mp4', 'text': 'Ayah'},
      ],
      'bottomItems': [
        {'imageUrl': 'a.png', 'text': 'Ayah'},
      ],
      'correctMatches': {'0': 0},
    });

    expect((content! as MatchingQuiz).correctMatches, const {0: 0});
  });

  test('rumpang dan ketik jawaban', () {
    expect(
      LessonContentParser.parse(const {
        'type': 'gif_missing_word_quiz',
        'questionText': 'Lengkapi',
        'fullPhrase': 'Saya _____ ayah',
        'options': ['sayang', 'benci'],
        'correctOptionIndex': 0,
      }),
      isA<MissingWordQuiz>().having((q) => q.correctText, 'jawaban', 'sayang'),
    );
    expect(
      LessonContentParser.parse(const {
        'type': 'gif_input_word_quiz',
        'questionText': 'Ketik',
        'correctAnswer': 'Ayah',
      }),
      const InputWordQuiz(questionText: 'Ketik', correctAnswer: 'Ayah'),
    );
  });

  test('tipe tidak dikenal diabaikan', () {
    expect(LessonContentParser.parse(const {'type': 'video'}), isNull);
  });
}
