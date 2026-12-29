import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/streak_policy.dart';

class LessonProgressWrite {
  const LessonProgressWrite({
    required this.user,
    required this.currentLesson,
    this.nextLesson,
  });

  factory LessonProgressWrite.compute({
    required Map<String, dynamic> user,
    required Map<String, dynamic>? currentProgress,
    required LessonSubmission submission,
    required DateTime today,
  }) {
    final score = submission.score;
    final alreadyCompleted = currentProgress?['isCompleted'] == true;
    final previousScore = (currentProgress?['score'] as num?)?.toInt() ?? 0;
    final firstPass = score.passed && !alreadyCompleted;
    final lastActivity = user['lastActivityDate'];
    final day = DateTime(today.year, today.month, today.day);

    return LessonProgressWrite(
      user: {
        'xp': ((user['xp'] as num?)?.toInt() ?? 0) + score.xp,
        'streak': StreakPolicy.next(
          lastActivityDate: lastActivity is Timestamp
              ? lastActivity.toDate()
              : null,
          currentStreak: (user['streak'] as num?)?.toInt() ?? 0,
          today: day,
        ),
        'lastActivityDate': Timestamp.fromDate(day),
        if (firstPass)
          'isyarat':
              ((user['isyarat'] as num?)?.toInt() ?? 0) +
              submission.isyaratCount,
      },
      currentLesson: {
        'isCompleted': alreadyCompleted || score.passed,
        'score': max(previousScore, score.percentage),
        'lastAccessed': FieldValue.serverTimestamp(),
      },
      nextLesson: firstPass && submission.nextLessonId != null
          ? const {'isLocked': false, 'isCompleted': false, 'score': 0}
          : null,
    );
  }

  final Map<String, dynamic> user;
  final Map<String, dynamic> currentLesson;
  final Map<String, dynamic>? nextLesson;
}
