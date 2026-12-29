import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

abstract final class ProfileTextStyles {
  static TextStyle get title => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get changeAvatar => GoogleFonts.poppins(
    color: AppColors.link,
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get label => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get input => GoogleFonts.poppins(
    fontSize: 16,
    color: AppColors.black,
    fontWeight: FontWeight.w400,
  );

  static TextStyle get version => GoogleFonts.poppins(
    color: AppColors.versionText,
    fontSize: 12,
    fontWeight: FontWeight.w300,
  );

  static TextStyle get sheetTitle => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get message => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 14,
    fontWeight: FontWeight.w300,
  );
}
