import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class DfConfirmDialog extends StatelessWidget {
  const DfConfirmDialog({
    required this.icon,
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.confirmColor,
    required this.confirmTextColor,
    required this.cancelLabel,
    this.minHeight = 340,
    super.key,
  });

  final String icon;
  final String title;
  final String message;
  final String confirmLabel;
  final Color confirmColor;
  final Color confirmTextColor;
  final String cancelLabel;
  final double minHeight;

  static Future<bool> show(
    BuildContext context,
    DfConfirmDialog dialog,
  ) async =>
      await showDialog<bool>(context: context, builder: (_) => dialog) ?? false;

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
        constraints: BoxConstraints(minHeight: minHeight),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 25),
            Image(width: 100, height: 100, image: AssetImage(icon)),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: AppColors.black,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              message,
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
              label: confirmLabel,
              color: confirmColor,
              textColor: confirmTextColor,
              onTap: () => Navigator.of(context).pop(true),
            ),
            const SizedBox(height: 10),
            _button(
              label: cancelLabel,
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
