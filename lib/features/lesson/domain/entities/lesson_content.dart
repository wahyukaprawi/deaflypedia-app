import 'package:equatable/equatable.dart';

sealed class LessonContent extends Equatable {
  const LessonContent();
}

final class VocabularyContent extends LessonContent {
  const VocabularyContent({
    required this.title,
    required this.word,
    this.videoUrl,
  });

  final String title;
  final String word;
  final String? videoUrl;

  @override
  List<Object?> get props => [title, word, videoUrl];
}

sealed class QuizContent extends LessonContent {
  const QuizContent({required this.questionText});

  final String questionText;

  String get correctText;
}

class MediaOption extends Equatable {
  const MediaOption({required this.mediaUrl, required this.text});

  final String? mediaUrl;
  final String text;

  @override
  List<Object?> get props => [mediaUrl, text];
}

sealed class ChoiceQuiz extends QuizContent {
  const ChoiceQuiz({required super.questionText, required this.correctIndex});

  final int correctIndex;

  bool isCorrect(int? selectedIndex) => selectedIndex == correctIndex;
}

final class TextChoiceQuiz extends ChoiceQuiz {
  const TextChoiceQuiz({
    required super.questionText,
    required super.correctIndex,
    required this.options,
    this.videoUrl,
  });

  final List<String> options;
  final String? videoUrl;

  @override
  String get correctText =>
      correctIndex < options.length ? options[correctIndex] : '';

  @override
  List<Object?> get props => [questionText, correctIndex, options, videoUrl];
}

final class GifChoiceQuiz extends ChoiceQuiz {
  const GifChoiceQuiz({
    required super.questionText,
    required super.correctIndex,
    required this.options,
  });

  final List<MediaOption> options;

  @override
  String get correctText =>
      correctIndex < options.length ? options[correctIndex].text : '';

  @override
  List<Object?> get props => [questionText, correctIndex, options];
}

final class ImageChoiceQuiz extends ChoiceQuiz {
  const ImageChoiceQuiz({
    required super.questionText,
    required super.correctIndex,
    required this.options,
    this.videoUrl,
  });

  final List<MediaOption> options;
  final String? videoUrl;

  @override
  String get correctText =>
      correctIndex < options.length ? options[correctIndex].text : '';

  @override
  List<Object?> get props => [questionText, correctIndex, options, videoUrl];
}

final class MatchingQuiz extends QuizContent {
  const MatchingQuiz({
    required super.questionText,
    required this.topItems,
    required this.bottomItems,
    required this.correctMatches,
  });

  final List<MediaOption> topItems;
  final List<MediaOption> bottomItems;
  final Map<int, int> correctMatches;

  bool isCorrect(Map<int, int> matches) {
    if (matches.length != correctMatches.length) return false;
    for (final MapEntry(:key, :value) in matches.entries) {
      if (correctMatches[key] != value) return false;
    }
    return true;
  }

  @override
  String get correctText => '';

  @override
  List<Object?> get props => [
    questionText,
    topItems,
    bottomItems,
    correctMatches,
  ];
}

final class MissingWordQuiz extends QuizContent {
  const MissingWordQuiz({
    required super.questionText,
    required this.phrase,
    required this.options,
    required this.correctIndex,
    this.videoUrl,
  });

  static const String blank = '_____';

  final String phrase;
  final List<String> options;
  final int correctIndex;
  final String? videoUrl;

  @override
  String get correctText =>
      correctIndex < options.length ? options[correctIndex] : '';

  bool isCorrect(String? selected) =>
      selected != null && selected == correctText;

  @override
  List<Object?> get props => [
    questionText,
    phrase,
    options,
    correctIndex,
    videoUrl,
  ];
}

final class InputWordQuiz extends QuizContent {
  const InputWordQuiz({
    required super.questionText,
    required this.correctAnswer,
    this.videoUrl,
  });

  final String correctAnswer;
  final String? videoUrl;

  @override
  String get correctText => correctAnswer;

  bool isCorrect(String input) =>
      input.toLowerCase().trim() == correctAnswer.toLowerCase().trim();

  @override
  List<Object?> get props => [questionText, correctAnswer, videoUrl];
}
