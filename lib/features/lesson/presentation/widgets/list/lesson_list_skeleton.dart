import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/list/lesson_card.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/list/lesson_path.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/list/lesson_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class LessonListSkeleton extends StatelessWidget {
  const LessonListSkeleton({this.itemCount = 3, super.key});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return LessonPath(
      itemCount: itemCount,
      isCompleted: (_) => false,
      itemBuilder: (_) => Container(
        width: double.infinity,
        height: LessonCard.height,
        decoration: LessonCard.decoration,
        padding: LessonCard.padding,
        child: AppShimmer(
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerText(
                      'Pelajaran 1',
                      style: LessonListTextStyles.cardTitle,
                    ),
                    ShimmerText(
                      'Kosakata dasar',
                      style: LessonListTextStyles.cardDescription,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              const Align(
                alignment: Alignment.topLeft,
                child: ShimmerBox(
                  width: LessonCard.iconCircle,
                  height: LessonCard.iconCircle,
                  circle: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
