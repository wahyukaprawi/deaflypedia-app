import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class LessonContentSkeleton extends StatelessWidget {
  const LessonContentSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Column(
        children: [
          const SizedBox(height: 20),
          ShimmerText('Apa arti isyarat ini?', style: LearnTextStyles.question),
          const SizedBox(height: 20),
          const ShimmerBox(width: double.infinity, height: 275, radius: 0),
          const SizedBox(height: 30),
          for (var i = 0; i < 2; i++)
            const Padding(
              padding: EdgeInsets.only(left: 25, right: 25, bottom: 10),
              child: ShimmerBox(width: double.infinity, height: 50, radius: 10),
            ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25),
            child: ShimmerBox(width: double.infinity, height: 50, radius: 50),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
