import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/home_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class DailyBonusCard extends StatelessWidget {
  const DailyBonusCard({
    required this.canClaim,
    required this.onClaim,
    super.key,
  });

  static const double height = 73;
  static const double buttonHeight = 31;

  final bool canClaim;
  final VoidCallback onClaim;

  static TextStyle get titleStyle => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get rewardStyle => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      height: height,
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 15, right: 10),
              child: Row(
                children: [
                  const Image(
                    width: 19,
                    height: 17,
                    image: AssetImage(AppAssets.icGift),
                  ),
                  const SizedBox(width: 8),
                  Text('Bonus harian', style: titleStyle),
                  const Spacer(),
                  Image(
                    width: 17,
                    height: 17,
                    image: AssetImage(
                      canClaim ? AppAssets.icXp : AppAssets.icCircleCheck,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    canClaim ? '15 XP' : 'sudah diklaim',
                    style: rewardStyle,
                  ),
                ],
              ),
            ),
          ),
          Semantics(
            button: true,
            enabled: canClaim,
            child: InkWell(
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              onTap: canClaim ? onClaim : null,
              child: Container(
                height: buttonHeight,
                decoration: BoxDecoration(
                  color: canClaim
                      ? AppColors.primary
                      : AppColors.primaryDisabled,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(7),
                    bottomRight: Radius.circular(7),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.cardShadow,
                      blurRadius: 5,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  canClaim ? 'Kumpulkan' : '15 XP Terkumpul',
                  style: GoogleFonts.poppins(
                    color: AppColors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
