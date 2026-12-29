import 'package:bloc_test/bloc_test.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/usecases/watch_leaderboard_usecase.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/bloc/leaderboard_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

class MockWatchLeaderboard extends Mock implements WatchLeaderboardUseCase {}

void main() {
  late MockWatchLeaderboard watch;
  final board = Leaderboard.fromRanked(tEntries(4));
  final empty = Leaderboard.fromRanked(const []);

  setUp(() => watch = MockWatchLeaderboard());

  blocTest<LeaderboardCubit, LeaderboardState>(
    'data siap',
    setUp: () =>
        when(() => watch(const NoParams()))
            .thenAnswer((_) => Stream.value(board)),
    build: () => LeaderboardCubit(watch),
    act: (cubit) => cubit.start(),
    expect: () => [
      LeaderboardState(status: LeaderboardStatus.ready, leaderboard: board),
    ],
  );

  blocTest<LeaderboardCubit, LeaderboardState>(
    'tanpa pengguna',
    setUp: () =>
        when(() => watch(const NoParams()))
            .thenAnswer((_) => Stream.value(empty)),
    build: () => LeaderboardCubit(watch),
    act: (cubit) => cubit.start(),
    expect: () => [
      LeaderboardState(status: LeaderboardStatus.empty, leaderboard: empty),
    ],
  );

  blocTest<LeaderboardCubit, LeaderboardState>(
    'error stream',
    setUp: () =>
        when(() => watch(const NoParams()))
            .thenAnswer((_) => Stream.error('denied')),
    build: () => LeaderboardCubit(watch),
    act: (cubit) => cubit.start(),
    expect: () => [const LeaderboardState(status: LeaderboardStatus.failure)],
  );
}
