abstract final class StreakPolicy {
  static int next({
    required DateTime? lastActivityDate,
    required int currentStreak,
    required DateTime today,
  }) {
    if (lastActivityDate == null) return 1;
    final lastDay = DateTime(
      lastActivityDate.year,
      lastActivityDate.month,
      lastActivityDate.day,
    );
    final day = DateTime(today.year, today.month, today.day);
    return switch (day.difference(lastDay).inDays) {
      0 => currentStreak,
      1 => currentStreak + 1,
      _ => 1,
    };
  }
}
