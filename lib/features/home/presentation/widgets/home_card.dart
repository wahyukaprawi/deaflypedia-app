import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class HomeCard extends StatelessWidget {
  const HomeCard({required this.height, required this.child, super.key});

  final double height;
  final Widget child;

  static final BoxDecoration decoration = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(7),
    border: Border.all(color: AppColors.cardBorder),
    boxShadow: const [
      BoxShadow(
        color: AppColors.cardShadow,
        blurRadius: 5,
        offset: Offset(0, 2),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: decoration,
      child: child,
    );
  }
}
