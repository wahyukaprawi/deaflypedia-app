import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/repository/leaderboard_repository.dart';

class WatchLeaderboardUseCase implements StreamUseCase<Leaderboard, NoParams> {
  const WatchLeaderboardUseCase(this._repository);

  final LeaderboardRepository _repository;

  @override
  Stream<Leaderboard> call(NoParams params) => _repository.watchLeaderboard();
}
