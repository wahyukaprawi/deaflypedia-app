import 'package:equatable/equatable.dart';

class Lesson extends Equatable {
  const Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.isLocked,
    required this.isCompleted,
  });

  final String id;
  final String title;
  final String description;
  final bool isLocked;
  final bool isCompleted;

  static List<Lesson> buildAll(
    List<LessonInfo> lessons,
    Map<String, bool> completedById,
  ) {
    return [
      for (final (index, info) in lessons.indexed)
        Lesson(
          id: info.id,
          title: info.title,
          description: info.description,
          isCompleted: completedById[info.id] ?? false,
          isLocked:
              index != 0 && !(completedById[lessons[index - 1].id] ?? false),
        ),
    ];
  }

  @override
  List<Object?> get props => [id, title, description, isLocked, isCompleted];
}

class LessonInfo extends Equatable {
  const LessonInfo({
    required this.id,
    required this.title,
    required this.description,
  });

  final String id;
  final String title;
  final String description;

  @override
  List<Object?> get props => [id, title, description];
}
