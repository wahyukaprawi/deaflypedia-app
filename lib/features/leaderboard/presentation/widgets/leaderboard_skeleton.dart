import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_row.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_text_styles.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/podium_user.dart';
import 'package:material_ui/material_ui.dart';

class LeaderboardSkeleton extends StatelessWidget {
  const LeaderboardSkeleton({this.rowCount = 5, super.key});

  final int rowCount;

  Widget _podiumUser({required bool lowered}) {
    return Transform.translate(
      offset: lowered ? PodiumUser.lowered : Offset.zero,
      child: AppShimmer(
        baseColor: AppColors.white.withValues(alpha: 0.35),
        highlightColor: AppColors.white.withValues(alpha: 0.6),
        child: Column(
          children: [
            const ShimmerBox(
              width: PodiumUser.avatarSize,
              height: PodiumUser.avatarSize,
              circle: true,
            ),
            const SizedBox(height: 10),
            ShimmerText('Pengguna', style: LeaderboardTextStyles.podiumName),
            ShimmerText('100 XP', style: LeaderboardTextStyles.podiumXp),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 25),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Row(
            children: [
              Expanded(child: _podiumUser(lowered: true)),
              Expanded(child: _podiumUser(lowered: false)),
              Expanded(child: _podiumUser(lowered: true)),
            ],
          ),
        ),
        const SizedBox(height: 59),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(
            left: 25,
            right: 25,
            top: 25,
            bottom: 10,
          ),
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(35),
              topRight: Radius.circular(35),
            ),
          ),
          child: AppShimmer(
            child: Column(
              children: [
                for (var i = 0; i < rowCount; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      height: LeaderboardRow.height,
                      decoration: LeaderboardRow.decoration,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          ShimmerText(
                            '4.',
                            style: LeaderboardTextStyles.rowText,
                          ),
                          const SizedBox(width: 12),
                          const ShimmerBox(
                            width: LeaderboardRow.avatarSize,
                            height: LeaderboardRow.avatarSize,
                            circle: true,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: ShimmerText(
                                'Pengguna',
                                style: LeaderboardTextStyles.rowText,
                              ),
                            ),
                          ),
                          ShimmerText(
                            '100 XP',
                            style: LeaderboardTextStyles.rowXp,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
