import 'package:deaflypedia_v2/core/error/guard.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/home/data/data_sources/home_local_data_source.dart';
import 'package:deaflypedia_v2/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/category_progress.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/daily_bonus_policy.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';
import 'package:deaflypedia_v2/features/home/domain/repository/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl({required this._remote, required this._local});

  final HomeRemoteDataSource _remote;
  final HomeLocalDataSource _local;

  @override
  Stream<UserStats> watchUserStats() =>
      _remote.watchUserStats().map((model) => model.toEntity());

  @override
  Stream<List<CategoryProgress>> watchCategoryProgress() async* {
    final categories = (await _remote.getCategories())
        .map((m) => m.toEntity())
        .toList();
    yield* _remote
        .watchLessonCompletion(categories.map((c) => c.id).toList())
        .map((completion) => CategoryProgress.build(categories, completion));
  }

  @override
  Future<Result<bool>> claimDailyBonus(DateTime now) => guard(
    () => _remote.claimDailyBonus(
      now: now,
      xp: DailyBonusPolicy.xp,
      canClaim: (lastClaim) => DailyBonusPolicy.canClaim(lastClaim, now),
    ),
  );

  @override
  bool isCoachMarkShown() => _local.isCoachMarkShown(_remote.currentUid);

  @override
  Future<void> markCoachMarkShown() =>
      _local.markCoachMarkShown(_remote.currentUid);
}
