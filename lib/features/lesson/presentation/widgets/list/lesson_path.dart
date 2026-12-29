import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class LessonPath extends StatelessWidget {
  const LessonPath({
    required this.itemCount,
    required this.isCompleted,
    required this.itemBuilder,
    super.key,
  });

  final int itemCount;
  final bool Function(int index) isCompleted;
  final Widget Function(int index) itemBuilder;

  Color _trackColor(bool completed) =>
      completed ? AppColors.primaryDisabledDark : AppColors.lessonTrack;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < itemCount; index++)
          Stack(
            children: [
              Positioned(
                right: 42,
                top: index == 0 ? 50 : 0,
                bottom: index == itemCount - 1 ? 50 : 0,
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        width: 13,
                        color: _trackColor(index > 0 && isCompleted(index - 1)),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        width: 13,
                        color: _trackColor(isCompleted(index)),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.5),
                child: Row(children: [Expanded(child: itemBuilder(index))]),
              ),
            ],
          ),
      ],
    );
  }
}
