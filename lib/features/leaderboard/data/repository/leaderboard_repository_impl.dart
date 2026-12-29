import 'package:deaflypedia_v2/features/leaderboard/data/data_sources/leaderboard_remote_data_source.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/repository/leaderboard_repository.dart';

class LeaderboardRepositoryImpl implements LeaderboardRepository {
  const LeaderboardRepositoryImpl(this._remote);

  final LeaderboardRemoteDataSource _remote;

  @override
  Stream<Leaderboard> watchLeaderboard() =>
      _remote.watchTopUsers(Leaderboard.limit).map(Leaderboard.fromRanked);
}
