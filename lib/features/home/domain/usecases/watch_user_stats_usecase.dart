import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';
import 'package:deaflypedia_v2/features/home/domain/repository/home_repository.dart';

class WatchUserStatsUseCase implements StreamUseCase<UserStats, NoParams> {
  const WatchUserStatsUseCase(this._repository);

  final HomeRepository _repository;

  @override
  Stream<UserStats> call(NoParams params) => _repository.watchUserStats();
}
