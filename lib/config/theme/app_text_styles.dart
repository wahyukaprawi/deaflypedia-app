import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Style teks standar (Poppins), dirangkum dari ukuran yang dipakai di V1.
abstract final class AppTextStyles {
  static TextStyle get brand => GoogleFonts.poppins(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    color: AppColors.primary,
  );

  static TextStyle get heading => GoogleFonts.poppins(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static TextStyle get title => GoogleFonts.poppins(
    fontSize: 21,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static TextStyle get button => GoogleFonts.poppins(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static TextStyle get body => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );

  static TextStyle get bodySmall => GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );

  static TextStyle get caption => GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
}
