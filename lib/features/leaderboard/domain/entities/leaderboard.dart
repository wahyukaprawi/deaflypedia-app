import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard_entry.dart';
import 'package:equatable/equatable.dart';

class RankedEntry extends Equatable {
  const RankedEntry({required this.rank, required this.entry});

  final int rank;
  final LeaderboardEntry entry;

  @override
  List<Object?> get props => [rank, entry];
}

class Leaderboard extends Equatable {
  const Leaderboard._({required this.podium, required this.others});

  factory Leaderboard.fromRanked(List<LeaderboardEntry> entries) {
    final ranked = [
      for (final (index, entry) in entries.indexed)
        RankedEntry(rank: index + 1, entry: entry),
    ];
    return Leaderboard._(
      podium: ranked.take(podiumSize).toList(),
      others: ranked.skip(podiumSize).toList(),
    );
  }

  static const int podiumSize = 3;
  static const int limit = 20;

  final List<RankedEntry> podium;
  final List<RankedEntry> others;

  bool get isEmpty => podium.isEmpty;

  RankedEntry? rank(int rank) =>
      rank <= podium.length ? podium[rank - 1] : null;

  @override
  List<Object?> get props => [podium, others];
}
