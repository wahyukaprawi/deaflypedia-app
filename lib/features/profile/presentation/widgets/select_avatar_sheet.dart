import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/widgets/df_avatar.dart';
import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/features/profile/presentation/bloc/avatar_picker/avatar_picker_cubit.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_text_styles.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class SelectAvatarSheet extends StatelessWidget {
  const SelectAvatarSheet({required this.onSelected, super.key});

  static const SliverGridDelegate _delegate =
      SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 15,
        crossAxisSpacing: 20,
      );

  final ValueChanged<String> onSelected;

  static Future<void> show(
    BuildContext context, {
    required ValueChanged<String> onSelected,
    String? currentUrl,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: BlocProvider(
          create: (_) => sl<AvatarPickerCubit>()..load(currentUrl: currentUrl),
          child: SelectAvatarSheet(onSelected: onSelected),
        ),
      ),
    );
  }

  static double itemSize(BuildContext context) =>
      (MediaQuery.sizeOf(context).width - 25 * 2 - 20 * 2) / 3 - 10;

  @override
  Widget build(BuildContext context) {
    final size = itemSize(context);
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 25, right: 25, bottom: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              width: 108,
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 5),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    'Pilih Avatar',
                    style: ProfileTextStyles.sheetTitle,
                  ),
                ),
                const Spacer(),
                InkWell(
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  overlayColor: const WidgetStatePropertyAll(
                    Colors.transparent,
                  ),
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.sheetClose,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      size: 24,
                      semanticLabel: 'Tutup',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            BlocBuilder<AvatarPickerCubit, AvatarPickerState>(
              builder: (context, state) => switch (state.status) {
                AvatarPickerStatus.loading => AppShimmer(
                  child: GridView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 6,
                    gridDelegate: _delegate,
                    itemBuilder: (_, _) => Center(
                      child: ShimmerBox(
                        width: size,
                        height: size,
                        circle: true,
                      ),
                    ),
                  ),
                ),
                AvatarPickerStatus.failure => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    children: [
                      Text(
                        'Gagal memuat avatar',
                        style: ProfileTextStyles.message,
                      ),
                      TextButton(
                        onPressed: () =>
                            context.read<AvatarPickerCubit>().load(),
                        child: Text(
                          'Coba lagi',
                          style: GoogleFonts.poppins(
                            color: AppColors.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AvatarPickerStatus.ready => GridView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.avatars.length,
                  gridDelegate: _delegate,
                  itemBuilder: (context, index) => _AvatarOption(
                    url: state.avatars[index].url,
                    size: size,
                    index: index,
                    selected: state.selectedIndex == index,
                    onTap: () {
                      final avatar = context.read<AvatarPickerCubit>().toggle(
                        index,
                      );
                      if (avatar != null) onSelected(avatar.url);
                    },
                  ),
                ),
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AvatarOption extends StatelessWidget {
  const _AvatarOption({
    required this.url,
    required this.size,
    required this.index,
    required this.selected,
    required this.onTap,
  });

  final String url;
  final double size;
  final int index;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: 'Avatar ${index + 1}',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected
                        ? AppColors.primaryLight
                        : Colors.transparent,
                    width: 3,
                  ),
                ),
                child: DfAvatar(url: url, size: size),
              ),
              if (selected)
                Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.black.withValues(alpha: 0.3),
                  ),
                ),
              if (selected)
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
  }
}
