import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/list/lesson_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class LessonCard extends StatelessWidget {
  const LessonCard({required this.lesson, required this.onTap, super.key});

  static const double height = 109;
  static const double iconCircle = 55;

  final Lesson lesson;
  final VoidCallback onTap;

  static final BoxDecoration decoration = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(7),
    border: Border.all(color: AppColors.cardBorder),
  );

  static const EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 15,
  );

  @override
  Widget build(BuildContext context) {
    final (icon, size) = lesson.isCompleted
        ? (Icons.check, 30.0)
        : lesson.isLocked
        ? (Icons.lock, 27.5)
        : (Icons.play_arrow_rounded, 40.0);

    return Semantics(
      button: true,
      label: lesson.title,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: height,
          decoration: decoration,
          padding: padding,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(lesson.title, style: LessonListTextStyles.cardTitle),
                    Text(
                      lesson.description,
                      style: LessonListTextStyles.cardDescription,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  width: iconCircle,
                  height: iconCircle,
                  decoration: BoxDecoration(
                    color: lesson.isCompleted && !lesson.isLocked
                        ? AppColors.primarySoft
                        : AppColors.lessonTrack,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: size,
                    color: lesson.isCompleted
                        ? AppColors.primaryLight
                        : AppColors.iconMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
