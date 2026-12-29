import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

abstract final class LeaderboardTextStyles {
  static TextStyle get title => GoogleFonts.poppins(
    color: AppColors.white,
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get podiumName => GoogleFonts.poppins(
    color: AppColors.white,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static TextStyle get podiumXp => GoogleFonts.poppins(
    color: AppColors.white,
    fontSize: 14,
    fontWeight: FontWeight.w700,
  );

  static TextStyle get rowText => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 15,
    fontWeight: FontWeight.w400,
  );

  static TextStyle get rowXp => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 13,
    fontWeight: FontWeight.w700,
  );

  static TextStyle get message => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 14,
    fontWeight: FontWeight.w300,
  );
}
