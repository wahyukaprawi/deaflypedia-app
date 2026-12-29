import 'package:deaflypedia_v2/features/auth/data/data_sources/user_remote_data_source.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sortLessonIds mengurutkan berdasarkan angka', () {
    expect(sortLessonIds(['lesson_10', 'lesson_2', 'lesson_1', 'lesson_3']), [
      'lesson_1',
      'lesson_2',
      'lesson_3',
      'lesson_10',
    ]);
  });
}
