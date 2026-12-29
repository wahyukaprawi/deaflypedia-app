import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_header.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class ProfileSkeleton extends StatelessWidget {
  const ProfileSkeleton({super.key});

  static const double fieldHeight = 54;

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Column(
        children: [
          const ShimmerBox(
            width: ProfileHeader.avatarSize,
            height: ProfileHeader.avatarSize,
            circle: true,
          ),
          const SizedBox(height: 20),
          ShimmerText('GANTI AVATAR', style: ProfileTextStyles.changeAvatar),
          const SizedBox(height: 50),
          for (final (index, label) in const [
            'Nama',
            'Umur',
            'Klasifikasi',
          ].indexed) ...[
            if (index > 0) const SizedBox(height: 15),
            Align(
              alignment: Alignment.topLeft,
              child: ShimmerText(label, style: ProfileTextStyles.label),
            ),
            const SizedBox(height: 5),
            const ShimmerBox(
              width: double.infinity,
              height: fieldHeight,
              radius: 7,
            ),
          ],
        ],
      ),
    );
  }
}
