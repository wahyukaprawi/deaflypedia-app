import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/util/text_format.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/category_progress.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({required this.item, required this.onTap, super.key});

  static const double size = 90;
  static const double iconSize = 46;

  final CategoryProgress item;
  final VoidCallback onTap;

  static TextStyle get labelStyle => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 14,
    fontWeight: FontWeight.w300,
  );

  @override
  Widget build(BuildContext context) {
    final category = item.category;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              if (item.isLocked) ...[
                Container(
                  width: size,
                  height: size,
                  decoration: const BoxDecoration(
                    color: AppColors.lockedCircle,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: _Icon(category.iconLockUrl),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 24,
                    height: 24,
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryDisabledDark,
                    ),
                    child: const Image(
                      width: 8,
                      height: 10.5,
                      image: AssetImage(AppAssets.icLock),
                      color: AppColors.white,
                    ),
                  ),
                ),
              ] else
                CircularPercentIndicator(
                  radius: size / 2,
                  lineWidth: 4,
                  percent: item.progress.clamp(0, 1),
                  center: Container(
                    width: 80,
                    height: 80,
                    alignment: Alignment.center,
                    child: _Icon(
                      item.hasProgress
                          ? category.iconUnlockUrl
                          : category.iconLockUrl,
                    ),
                  ),
                  progressColor: AppColors.primaryDisabledDark,
                  backgroundColor: AppColors.progressTrack,
                  circularStrokeCap: CircularStrokeCap.round,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            capitalizeWords(category.id),
            style: labelStyle,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _Icon extends StatelessWidget {
  const _Icon(this.url);

  final String url;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: CategoryItem.iconSize,
      height: CategoryItem.iconSize,
      child: url.isEmpty
          ? null
          : Image.network(
              url,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
    );
  }
}
