import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ExitLessonDialog extends StatelessWidget {
  const ExitLessonDialog({super.key});

  static Future<bool> show(BuildContext context) async =>
      await showDialog<bool>(
        context: context,
        builder: (_) => const ExitLessonDialog(),
      ) ??
      false;

  Widget _button({
    required String label,
    required Color color,
    required Color textColor,
    required VoidCallback onTap,
    Color? border,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Semantics(
        button: true,
        child: InkWell(
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          onTap: onTap,
          child: Container(
            width: double.infinity,
            height: 45,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(50),
              border: border == null ? null : Border.all(color: border),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 340),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 25),
            const Image(
              width: 100,
              height: 100,
              image: AssetImage(AppAssets.icCircleExit),
            ),
            const SizedBox(height: 20),
            Text(
              'Keluar Pembelajaran',
              style: GoogleFonts.poppins(
                color: AppColors.black,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'Anda yakin ingin keluar sekarang?',
              style: GoogleFonts.poppins(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 5),
            const Divider(thickness: 1, color: AppColors.divider),
            const SizedBox(height: 5),
            _button(
              label: 'Keluar',
              color: AppColors.primarySoft,
              textColor: AppColors.primary,
              onTap: () => Navigator.of(context).pop(true),
            ),
            const SizedBox(height: 10),
            _button(
              label: 'Lanjut belajar',
              color: AppColors.white,
              textColor: AppColors.black,
              border: AppColors.divider,
              onTap: () => Navigator.of(context).pop(false),
            ),
            const SizedBox(height: 19),
          ],
        ),
      ),
    );
  }
}
