import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard_entry.dart';

abstract final class LeaderboardEntryModel {
  static LeaderboardEntry fromMap(String uid, Map<String, dynamic> data) {
    final username = data['username'];
    final avatar = data['avatar'];
    final xp = data['xp'];
    return LeaderboardEntry(
      uid: uid,
      username: username is String && username.isNotEmpty ? username : 'guest',
      avatarUrl: avatar is String && avatar.isNotEmpty ? avatar : null,
      xp: xp is num ? xp.toInt() : 0,
    );
  }
}
