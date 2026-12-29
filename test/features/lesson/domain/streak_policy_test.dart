import 'package:deaflypedia_v2/features/lesson/domain/entities/streak_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 12, 29, 15);

  int next(DateTime? last, [int streak = 3]) => StreakPolicy.next(
    lastActivityDate: last,
    currentStreak: streak,
    today: today,
  );

  test('hari yang sama tetap', () {
    expect(next(DateTime(2026, 12, 29, 1)), 3);
  });

  test('kemarin bertambah satu', () {
    expect(next(DateTime(2026, 12, 28, 23)), 4);
  });

  test('lewat lebih dari sehari atau belum pernah kembali ke 1', () {
    expect(next(DateTime(2026, 12, 26)), 1);
    expect(next(null), 1);
  });
}
