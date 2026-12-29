abstract final class DailyBonusPolicy {
  static const int xp = 15;
  static const int resetHour = 7;

  static bool canClaim(DateTime? lastClaim, DateTime now) {
    final todayReset = DateTime(now.year, now.month, now.day, resetHour);
    final periodStart = now.isBefore(todayReset)
        ? todayReset.subtract(const Duration(days: 1))
        : todayReset;
    return lastClaim == null || !lastClaim.isAfter(periodStart);
  }
}
