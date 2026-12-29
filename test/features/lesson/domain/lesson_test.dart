import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  test('lesson pertama selalu terbuka, lainnya butuh lesson sebelumnya', () {
    final lessons = Lesson.buildAll(tInfos, const {'lesson_1': true});

    expect(lessons.map((l) => l.isLocked), [false, false, true]);
    expect(lessons.map((l) => l.isCompleted), [true, false, false]);
  });

  test('tanpa progress hanya lesson pertama terbuka', () {
    final lessons = Lesson.buildAll(tInfos, const {});

    expect(lessons.map((l) => l.isLocked), [false, true, true]);
  });
}
