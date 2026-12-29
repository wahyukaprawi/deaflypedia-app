import 'package:deaflypedia_v2/features/home/domain/usecases/claim_daily_bonus_usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/home_coach_mark_usecases.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/watch_category_progress_usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/watch_user_stats_usecase.dart';
import 'package:mocktail/mocktail.dart';

class MockWatchUserStats extends Mock implements WatchUserStatsUseCase {}

class MockWatchCategoryProgress extends Mock
    implements WatchCategoryProgressUseCase {}

class MockClaimDailyBonus extends Mock implements ClaimDailyBonusUseCase {}

class MockIsCoachMarkShown extends Mock
    implements IsHomeCoachMarkShownUseCase {}

class MockMarkCoachMarkShown extends Mock
    implements MarkHomeCoachMarkShownUseCase {}
