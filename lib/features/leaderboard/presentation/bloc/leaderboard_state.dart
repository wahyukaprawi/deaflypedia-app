part of 'leaderboard_cubit.dart';

enum LeaderboardStatus { loading, ready, empty, failure }

final class LeaderboardState extends Equatable {
  const LeaderboardState({
    this.status = LeaderboardStatus.loading,
    this.leaderboard,
  });

  final LeaderboardStatus status;
  final Leaderboard? leaderboard;

  @override
  List<Object?> get props => [status, leaderboard];
}
