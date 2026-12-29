import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';

abstract final class LessonContentParser {
  static const String _noQuestion = 'Tidak ada teks pertanyaan';

  static LessonContent? parse(Map<String, dynamic> json) {
    final question = json['questionText'] as String? ?? _noQuestion;
    final video = json['gifUrl'] as String?;
    final correctIndex = (json['correctOptionIndex'] as num?)?.toInt() ?? 0;

    return switch (json['type']) {
      'vocabulary' => VocabularyContent(
        title: json['contentTitle'] as String? ?? 'Kosakata',
        word: json['vocabularyText'] as String? ?? 'Tidak ada teks kosakata',
        videoUrl: video,
      ),
      'quiz' => TextChoiceQuiz(
        questionText: question,
        correctIndex: correctIndex,
        options: _strings(json['options']),
        videoUrl: video,
      ),
      'gif_quiz' => GifChoiceQuiz(
        questionText: question,
        correctIndex: correctIndex,
        options: _media(json['options'], 'gifUrl'),
      ),
      'gif_image_quiz' => ImageChoiceQuiz(
        questionText: question,
        correctIndex: correctIndex,
        options: _media(json['options'], 'imageUrl'),
        videoUrl: video,
      ),
      'gif_image_matching_quiz' => MatchingQuiz(
        questionText: question,
        topItems: _media(json['topItems'], 'gifUrl'),
        bottomItems: _media(json['bottomItems'], 'imageUrl'),
        correctMatches: _matches(json['correctMatches']),
      ),
      'gif_missing_word_quiz' => MissingWordQuiz(
        questionText: question,
        phrase:
            json['fullPhrase'] as String? ?? 'Tidak ada teks kalimat lengkap',
        options: _strings(json['options']),
        correctIndex: correctIndex,
        videoUrl: video,
      ),
      'gif_input_word_quiz' => InputWordQuiz(
        questionText: question,
        correctAnswer: (json['correctAnswer'] ?? '').toString(),
        videoUrl: video,
      ),
      _ => null,
    };
  }

  static List<String> _strings(Object? value) =>
      value is List ? value.map((e) => e.toString()).toList() : const [];

  static List<MediaOption> _media(Object? value, String urlKey) {
    if (value is! List) return const [];
    return value.map((item) {
      if (item is Map) {
        return MediaOption(
          mediaUrl: item[urlKey] as String?,
          text: (item['text'] ?? '').toString(),
        );
      }
      return MediaOption(mediaUrl: null, text: item.toString());
    }).toList();
  }

  static Map<int, int> _matches(Object? value) {
    if (value is! Map) return const {};
    return {
      for (final MapEntry(:key, :value) in value.entries)
        if (int.tryParse(key.toString()) case final top?)
          if (value is num) top: value.toInt(),
    };
  }
}
