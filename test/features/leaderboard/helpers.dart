import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard_entry.dart';

List<LeaderboardEntry> tEntries(int count) => [
  for (var i = 0; i < count; i++)
    LeaderboardEntry(
      uid: 'u$i',
      username: 'User ${i + 1}',
      avatarUrl: null,
      xp: (count - i) * 10,
    ),
];

extension LeaderboardEntryName on LeaderboardEntry {
  LeaderboardEntry copyWithName(String name) =>
      LeaderboardEntry(uid: uid, username: name, avatarUrl: avatarUrl, xp: xp);
}
