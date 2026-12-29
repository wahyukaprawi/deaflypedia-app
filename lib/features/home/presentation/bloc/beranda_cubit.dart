import 'dart:async';

import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/category_progress.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/daily_bonus_policy.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/claim_daily_bonus_usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/home_coach_mark_usecases.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/watch_category_progress_usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/watch_user_stats_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'beranda_state.dart';

class BerandaCubit extends Cubit<BerandaState> {
  BerandaCubit({
    required this._watchUserStats,
    required this._watchCategoryProgress,
    required this._claimDailyBonus,
    required this._isCoachMarkShown,
    required this._markCoachMarkShown,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now,
       super(const BerandaState());

  final WatchUserStatsUseCase _watchUserStats;
  final WatchCategoryProgressUseCase _watchCategoryProgress;
  final ClaimDailyBonusUseCase _claimDailyBonus;
  final IsHomeCoachMarkShownUseCase _isCoachMarkShown;
  final MarkHomeCoachMarkShownUseCase _markCoachMarkShown;
  final DateTime Function() _now;

  StreamSubscription<UserStats>? _statsSubscription;
  StreamSubscription<List<CategoryProgress>>? _categoriesSubscription;

  void start() {
    _statsSubscription ??= _watchUserStats(const NoParams()).listen(
      (stats) => emit(
        state.copyWith(
          stats: stats,
          canClaimBonus: state.claimStatus == ClaimStatus.claiming
              ? false
              : DailyBonusPolicy.canClaim(stats.lastClaim, _now()),
        ),
      ),
      onError: _onError,
    );
    _categoriesSubscription ??= _watchCategoryProgress(const NoParams()).listen(
      (categories) => emit(state.copyWith(categories: categories)),
      onError: _onError,
    );
  }

  void _onError(Object error) {
    debugPrint('BerandaCubit: $error');
    emit(state.copyWith(hasError: true));
  }

  Future<void> claimDailyBonus() async {
    if (!state.canClaimBonus || state.claimStatus == ClaimStatus.claiming) {
      return;
    }
    emit(state.copyWith(claimStatus: ClaimStatus.claiming));

    final result = await _claimDailyBonus(_now());
    if (isClosed) return;

    emit(
      result.when(
        success: (claimed) => state.copyWith(
          claimStatus: claimed ? ClaimStatus.claimed : ClaimStatus.idle,
          canClaimBonus: false,
        ),
        failure: (_) => state.copyWith(claimStatus: ClaimStatus.idle),
      ),
    );
  }

  bool get shouldShowCoachMark {
    try {
      return !_isCoachMarkShown();
    } catch (_) {
      return false;
    }
  }

  Future<void> markCoachMarkShown() => _markCoachMarkShown();

  @override
  Future<void> close() async {
    await _statsSubscription?.cancel();
    await _categoriesSubscription?.cancel();
    return super.close();
  }
}
