import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class LessonTimerRing extends StatelessWidget {
  const LessonTimerRing({
    required this.timeLeft,
    required this.total,
    required this.running,
    super.key,
  });

  static const double size = 40;

  final int timeLeft;
  final int total;
  final bool running;

  @override
  Widget build(BuildContext context) {
    final safe = timeLeft > 10;
    final color = safe ? AppColors.primary : AppColors.errorDark;
    final target = running
        ? (timeLeft - 1).clamp(0, total) / total
        : timeLeft / total;

    return Semantics(
      label: 'Sisa waktu $timeLeft detik',
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: safe ? AppColors.primarySoft : AppColors.errorSoft,
              shape: BoxShape.circle,
            ),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: target),
              duration: running ? const Duration(seconds: 1) : Duration.zero,
              builder: (context, value, _) => CircularProgressIndicator(
                value: value,
                backgroundColor: AppColors.track,
                valueColor: AlwaysStoppedAnimation(color),
                strokeWidth: 3,
              ),
            ),
          ),
          ExcludeSemantics(
            child: Text(
              '$timeLeft',
              style: LearnTextStyles.timer.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
