import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/beranda_text_styles.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/category_grid.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/category_item.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/daily_bonus_card.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/home_card.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/stats_card.dart';
import 'package:material_ui/material_ui.dart';

class BerandaSkeleton extends StatelessWidget {
  const BerandaSkeleton({this.categoryCount = 5, super.key});

  final int categoryCount;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          const SizedBox(height: 50),
          Align(
            alignment: Alignment.centerLeft,
            child: AppShimmer(
              child: ShimmerText(
                'Halo, Nama Pengguna',
                style: BerandaTextStyles.greeting,
              ),
            ),
          ),
          const SizedBox(height: 15),
          HomeCard(
            height: StatsCard.height,
            child: AppShimmer(
              child: Row(
                children: [
                  for (final label in const ['XP', 'Streak', 'Isyarat'])
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const ShimmerBox(width: 26, height: 26, circle: true),
                          const SizedBox(height: 8),
                          ShimmerText(label, style: StatsCard.labelStyle),
                          ShimmerText('000', style: StatsCard.valueStyle),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          HomeCard(
            height: DailyBonusCard.height,
            child: AppShimmer(
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, right: 10),
                      child: Row(
                        children: [
                          const ShimmerBox(width: 19, height: 17, radius: 4),
                          const SizedBox(width: 8),
                          ShimmerText(
                            'Bonus harian',
                            style: DailyBonusCard.titleStyle,
                          ),
                          const Spacer(),
                          const ShimmerBox(width: 17, height: 17, circle: true),
                          const SizedBox(width: 5),
                          ShimmerText(
                            '15 XP',
                            style: DailyBonusCard.rewardStyle,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const ShimmerBox(
                    height: DailyBonusCard.buttonHeight,
                    radius: 0,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 25),
          AppShimmer(
            child: CategoryGrid(
              itemCount: categoryCount,
              itemBuilder: (_) => Column(
                children: [
                  const ShimmerBox(
                    width: CategoryItem.size,
                    height: CategoryItem.size,
                    circle: true,
                  ),
                  const SizedBox(height: 8),
                  ShimmerText('Kategori', style: CategoryItem.labelStyle),
                ],
              ),
            ),
          ),
          const SizedBox(height: 25),
        ],
      ),
    );
  }
}
