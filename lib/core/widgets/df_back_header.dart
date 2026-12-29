import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/widgets/df_progress_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Header tombol back + progress bar (dipakai di step onboarding).
class DfBackHeader extends StatelessWidget {
  const DfBackHeader({required this.progress, this.onBack, super.key});

  final double progress;

  /// Default: `Navigator.maybePop`.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 25, top: 16),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Kembali',
            onPressed: onBack ?? () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 26,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(child: DfProgressBar(value: progress)),
        ],
      ),
    );
  }
}
