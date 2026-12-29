import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Progress bar hijau beranimasi (0.0 – 1.0).
class DfProgressBar extends StatelessWidget {
  const DfProgressBar({required this.value, this.height = 22, super.key});

  final double value;
  final double height;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: value.clamp(0, 1)),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
      builder: (context, animated, _) => ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: LinearProgressIndicator(
          value: animated,
          minHeight: height,
          backgroundColor: AppColors.track,
          valueColor: const AlwaysStoppedAnimation(AppColors.primary),
        ),
      ),
    );
  }
}
