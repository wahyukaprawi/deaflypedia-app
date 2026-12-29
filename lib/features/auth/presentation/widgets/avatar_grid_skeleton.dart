import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/features/auth/presentation/widgets/onboarding_avatar_step.dart';
import 'package:material_ui/material_ui.dart';

class AvatarGridSkeleton extends StatelessWidget {
  const AvatarGridSkeleton({this.itemCount = 9, super.key});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: GridView.builder(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: itemCount,
        gridDelegate: AvatarGrid.delegate,
        itemBuilder: (_, _) => const Center(
          child: ShimmerBox(
            width: AvatarGrid.avatarSize,
            height: AvatarGrid.avatarSize,
            circle: true,
          ),
        ),
      ),
    );
  }
}
