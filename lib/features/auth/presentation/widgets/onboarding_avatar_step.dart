import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/onboarding/onboarding_cubit.dart';
import 'package:deaflypedia_v2/features/auth/presentation/widgets/avatar_grid_skeleton.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingAvatarStep extends StatelessWidget {
  const OnboardingAvatarStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          const SizedBox(height: 30),
          Text(
            'Pilih avatar untuk\nprofil Anda',
            style: AppTextStyles.title,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 25),
          Expanded(
            child: BlocBuilder<OnboardingCubit, OnboardingState>(
              buildWhen: (previous, current) =>
                  previous.avatarsStatus != current.avatarsStatus ||
                  previous.avatars != current.avatars ||
                  previous.selectedAvatar != current.selectedAvatar,
              builder: (context, state) {
                return switch (state.avatarsStatus) {
                  LoadStatus.initial ||
                  LoadStatus.loading => const AvatarGridSkeleton(),
                  LoadStatus.success || LoadStatus.failure => AvatarGrid(
                    avatars: state.avatars,
                    selected: state.selectedAvatar,
                    onTap: context.read<OnboardingCubit>().avatarToggled,
                  ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AvatarGrid extends StatelessWidget {
  const AvatarGrid({
    required this.avatars,
    required this.selected,
    required this.onTap,
    super.key,
  });

  static const double avatarSize = 87;
  static const SliverGridDelegate delegate =
      SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 6,
        crossAxisSpacing: 10,
      );

  final List<Avatar> avatars;
  final Avatar? selected;
  final ValueChanged<Avatar> onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      itemCount: avatars.length,
      gridDelegate: delegate,
      itemBuilder: (context, index) {
        final avatar = avatars[index];
        final isSelected = avatar == selected;
        return Semantics(
          button: true,
          selected: isSelected,
          label: 'Avatar ${index + 1}',
          child: GestureDetector(
            onTap: () => onTap(avatar),
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: avatarSize,
                    height: avatarSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryLight
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        avatar.url,
                        width: avatarSize,
                        height: avatarSize,
                        fit: BoxFit.cover,
                        color: isSelected
                            ? AppColors.black.withValues(alpha: 0.3)
                            : null,
                        colorBlendMode: isSelected ? BlendMode.darken : null,
                      ),
                    ),
                  ),
                  if (isSelected)
                    const Image(
                      width: 25,
                      height: 19,
                      image: AssetImage(AppAssets.icCheck),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
