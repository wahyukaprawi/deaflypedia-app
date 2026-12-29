import 'package:equatable/equatable.dart';

class LessonScore extends Equatable {
  const LessonScore({required this.correct, required this.total});

  static const int xpPerCorrect = 10;
  static const int passPercentage = 80;

  final int correct;
  final int total;

  int get xp => correct * xpPerCorrect;

  int get percentage =>
      total == 0 ? 0 : (correct / total * 100).round().clamp(0, 100);

  bool get passed => percentage >= passPercentage;

  @override
  List<Object?> get props => [correct, total];
}
