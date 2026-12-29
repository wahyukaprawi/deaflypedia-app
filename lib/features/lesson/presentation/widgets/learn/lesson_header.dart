import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/widgets/df_progress_bar.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_timer_ring.dart';
import 'package:material_ui/material_ui.dart';

class LessonHeader extends StatelessWidget {
  const LessonHeader({
    required this.progress,
    required this.onClose,
    this.timer,
    super.key,
  });

  final double progress;
  final VoidCallback onClose;
  final Widget? timer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 17),
      child: Row(
        children: [
          InkWell(
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            onTap: onClose,
            child: const Icon(
              Icons.close_rounded,
              size: 32,
              color: AppColors.primary,
              semanticLabel: 'Keluar pembelajaran',
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: DfProgressBar(value: progress)),
          const SizedBox(width: 13),
          timer ??
              const SizedBox(
                width: LessonTimerRing.size,
                height: LessonTimerRing.size,
              ),
        ],
      ),
    );
  }
}
