import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class LessonPillButton extends StatelessWidget {
  const LessonPillButton({
    required this.label,
    required this.onTap,
    this.color,
    this.textColor = AppColors.white,
    super.key,
  });

  const LessonPillButton.outline({
    required this.label,
    required this.onTap,
    super.key,
  }) : color = null,
       textColor = AppColors.black;

  final String label;
  final VoidCallback? onTap;
  final Color? color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Semantics(
      button: true,
      enabled: enabled,
      child: InkWell(
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: enabled ? color : AppColors.primaryDisabled,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: enabled ? textColor : AppColors.offWhite,
            ),
          ),
        ),
      ),
    );
  }
}
