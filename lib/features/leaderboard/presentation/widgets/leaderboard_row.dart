import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_avatar.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class LeaderboardRow extends StatelessWidget {
  const LeaderboardRow({required this.ranked, super.key});

  static const double height = 70;
  static const double avatarSize = 45;

  static final BoxDecoration decoration = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(7),
    border: Border.all(color: AppColors.cardBorder),
  );

  final RankedEntry ranked;

  @override
  Widget build(BuildContext context) {
    final entry = ranked.entry;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Semantics(
        container: true,
        label: 'Peringkat ${ranked.rank}, ${entry.username}, ${entry.xp} XP',
        excludeSemantics: true,
        child: Container(
          width: double.infinity,
          height: height,
          decoration: decoration,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              Text('${ranked.rank}.', style: LeaderboardTextStyles.rowText),
              const SizedBox(width: 12),
              LeaderboardAvatar(url: entry.avatarUrl, size: avatarSize),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  entry.username,
                  style: LeaderboardTextStyles.rowText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              const Image(
                width: 17,
                height: 17,
                image: AssetImage(AppAssets.icXp),
              ),
              const SizedBox(width: 5),
              Text('${entry.xp} XP', style: LeaderboardTextStyles.rowXp),
            ],
          ),
        ),
      ),
    );
  }
}
