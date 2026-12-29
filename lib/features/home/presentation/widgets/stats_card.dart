import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/home_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class StatsCardKeys {
  final GlobalKey card = GlobalKey();
  final GlobalKey xp = GlobalKey();
  final GlobalKey streak = GlobalKey();
  final GlobalKey isyarat = GlobalKey();
}

class StatsCard extends StatelessWidget {
  const StatsCard({required this.stats, required this.keys, super.key});

  static const double height = 113;

  final UserStats stats;
  final StatsCardKeys keys;

  static TextStyle get labelStyle => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 15,
    fontWeight: FontWeight.w300,
  );

  static TextStyle get valueStyle => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      key: keys.card,
      height: height,
      child: Row(
        children: [
          _StatItem(
            key: keys.xp,
            icon: AppAssets.icXp,
            label: 'XP',
            value: stats.xp,
          ),
          _StatItem(
            key: keys.streak,
            icon: AppAssets.icStreak,
            label: 'Streak',
            value: stats.streak,
          ),
          _StatItem(
            key: keys.isyarat,
            icon: AppAssets.icIsyarat,
            label: 'Isyarat',
            value: stats.isyarat,
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
  });

  final String icon;
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(width: 26, height: 26, image: AssetImage(icon)),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: '$label\n', style: StatsCard.labelStyle),
                TextSpan(text: '$value', style: StatsCard.valueStyle),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
