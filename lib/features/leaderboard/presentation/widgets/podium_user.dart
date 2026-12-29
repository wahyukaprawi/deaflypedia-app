import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_avatar.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class PodiumUser extends StatelessWidget {
  const PodiumUser({required this.ranked, super.key});

  static const double avatarSize = 76;
  static const Offset lowered = Offset(0, 30);

  final RankedEntry ranked;

  String get _medal => switch (ranked.rank) {
    1 => AppAssets.icMedal1,
    2 => AppAssets.icMedal2,
    _ => AppAssets.icMedal3,
  };

  @override
  Widget build(BuildContext context) {
    final entry = ranked.entry;
    return Transform.translate(
      offset: ranked.rank == 1 ? Offset.zero : lowered,
      child: Semantics(
        container: true,
        label: 'Peringkat ${ranked.rank}, ${entry.username}, ${entry.xp} XP',
        excludeSemantics: true,
        child: Column(
          children: [
            Stack(
              children: [
                LeaderboardAvatar(url: entry.avatarUrl, size: avatarSize),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Image(
                    width: 25,
                    height: 24,
                    image: AssetImage(_medal),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              entry.username,
              style: LeaderboardTextStyles.podiumName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text('${entry.xp} XP', style: LeaderboardTextStyles.podiumXp),
          ],
        ),
      ),
    );
  }
}

class Podium extends StatelessWidget {
  const Podium({required this.leaderboard, super.key});

  final Leaderboard leaderboard;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final rank in const [2, 1, 3])
            if (leaderboard.rank(rank) case final ranked?)
              Expanded(child: PodiumUser(ranked: ranked)),
        ],
      ),
    );
  }
}
