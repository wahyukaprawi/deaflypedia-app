import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';

abstract interface class LeaderboardRepository {
  Stream<Leaderboard> watchLeaderboard();
}
