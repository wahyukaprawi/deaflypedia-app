import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

abstract final class LessonListTextStyles {
  static TextStyle get header => GoogleFonts.poppins(
    color: AppColors.white,
    fontSize: 36,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  static TextStyle get cardTitle => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 15,
    fontWeight: FontWeight.w400,
  );

  static TextStyle get cardDescription => GoogleFonts.poppins(
    color: AppColors.textMuted,
    fontSize: 12,
    fontWeight: FontWeight.w300,
  );
}
