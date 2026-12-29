import 'dart:async';

import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/usecases/watch_leaderboard_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'leaderboard_state.dart';

class LeaderboardCubit extends Cubit<LeaderboardState> {
  LeaderboardCubit(this._watchLeaderboard) : super(const LeaderboardState());

  final WatchLeaderboardUseCase _watchLeaderboard;
  StreamSubscription<Leaderboard>? _subscription;

  void start() {
    _subscription ??= _watchLeaderboard(const NoParams()).listen(
      (leaderboard) => emit(
        LeaderboardState(
          status: leaderboard.isEmpty
              ? LeaderboardStatus.empty
              : LeaderboardStatus.ready,
          leaderboard: leaderboard,
        ),
      ),
      onError: (Object error) {
        debugPrint('LeaderboardCubit: $error');
        emit(const LeaderboardState(status: LeaderboardStatus.failure));
      },
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
