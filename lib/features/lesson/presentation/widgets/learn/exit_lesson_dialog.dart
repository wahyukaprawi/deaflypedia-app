import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/widgets/df_confirm_dialog.dart';
import 'package:material_ui/material_ui.dart';

abstract final class ExitLessonDialog {
  static Future<bool> show(BuildContext context) => DfConfirmDialog.show(
    context,
    const DfConfirmDialog(
      icon: AppAssets.icCircleExit,
      title: 'Keluar Pembelajaran',
      message: 'Anda yakin ingin keluar sekarang?',
      confirmLabel: 'Keluar',
      confirmColor: AppColors.primarySoft,
      confirmTextColor: AppColors.primary,
      cancelLabel: 'Lanjut belajar',
    ),
  );
}
