import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_detail.dart';

const tInfos = [
  LessonInfo(id: 'lesson_1', title: 'Pelajaran 1', description: 'Dasar'),
  LessonInfo(id: 'lesson_2', title: 'Pelajaran 2', description: 'Lanjut'),
  LessonInfo(id: 'lesson_3', title: 'Pelajaran 3', description: 'Mahir'),
];

const tLessons = [
  Lesson(
    id: 'lesson_1',
    title: 'Pelajaran 1',
    description: 'Dasar',
    isLocked: false,
    isCompleted: true,
  ),
  Lesson(
    id: 'lesson_2',
    title: 'Pelajaran 2',
    description: 'Lanjut',
    isLocked: false,
    isCompleted: false,
  ),
  Lesson(
    id: 'lesson_3',
    title: 'Pelajaran 3',
    description: 'Mahir',
    isLocked: true,
    isCompleted: false,
  ),
];

const tMatching = MatchingQuiz(
  questionText: 'Cocokkan',
  topItems: [
    MediaOption(mediaUrl: 'a.mp4', text: 'Ayah'),
    MediaOption(mediaUrl: 'b.mp4', text: 'Ibu'),
  ],
  bottomItems: [
    MediaOption(mediaUrl: 'b.png', text: 'Ibu'),
    MediaOption(mediaUrl: 'a.png', text: 'Ayah'),
  ],
  correctMatches: {0: 1, 1: 0},
);

const tDetail = LessonDetail(
  categoryId: 'warna',
  lessonId: 'lesson_1',
  nextLessonId: 'lesson_2',
  contents: [
    VocabularyContent(title: 'Kosakata', word: 'Ayah'),
    TextChoiceQuiz(
      questionText: 'Apa arti isyarat ini?',
      correctIndex: 1,
      options: ['Ayah', 'Ibu'],
    ),
    InputWordQuiz(questionText: 'Ketik artinya', correctAnswer: 'Kakak'),
  ],
);
