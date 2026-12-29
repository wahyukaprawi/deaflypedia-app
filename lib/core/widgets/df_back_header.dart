import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/widgets/df_progress_bar.dart';
import 'package:material_ui/material_ui.dart';

class DfBackHeader extends StatelessWidget {
  const DfBackHeader({required this.progress, this.onBack, super.key});

  final double progress;

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 25),
      child: Row(
        children: [
          Semantics(
            button: true,
            label: 'Kembali',
            child: InkWell(
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: onBack ?? () => Navigator.of(context).maybePop(),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 26,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: DfProgressBar(value: progress)),
        ],
      ),
    );
  }
}
