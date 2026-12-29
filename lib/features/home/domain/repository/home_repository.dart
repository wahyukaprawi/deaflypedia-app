import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/category_progress.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';

abstract interface class HomeRepository {
  Stream<UserStats> watchUserStats();

  Stream<List<CategoryProgress>> watchCategoryProgress();

  Future<Result<bool>> claimDailyBonus(DateTime now);

  bool isCoachMarkShown();

  Future<void> markCoachMarkShown();
}
