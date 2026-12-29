import 'package:deaflypedia_v2/features/home/domain/entities/daily_bonus_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  bool can(DateTime? last, DateTime now) =>
      DailyBonusPolicy.canClaim(last, now);

  test('belum pernah klaim → bisa', () {
    expect(can(null, DateTime(2026, 12, 29, 10)), isTrue);
  });

  test('sudah klaim setelah jam 07.00 hari ini → tidak bisa', () {
    expect(can(DateTime(2026, 12, 29, 8), DateTime(2026, 12, 29, 20)), isFalse);
  });

  test('klaim kemarin → bisa setelah jam 07.00', () {
    expect(
      can(DateTime(2026, 12, 28, 20), DateTime(2026, 12, 29, 7, 1)),
      isTrue,
    );
  });

  test(
    'sebelum jam 07.00, klaim tadi malam masih dihitung periode kemarin',
    () {
      expect(
        can(DateTime(2026, 12, 28, 23), DateTime(2026, 12, 29, 6)),
        isFalse,
      );
    },
  );

  test('sebelum jam 07.00, klaim kemarin pagi sebelum 07.00 → bisa', () {
    expect(can(DateTime(2026, 12, 28, 6), DateTime(2026, 12, 29, 6)), isTrue);
  });
}
