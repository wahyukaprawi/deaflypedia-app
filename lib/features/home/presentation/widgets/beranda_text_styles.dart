import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

abstract final class BerandaTextStyles {
  static TextStyle get greeting => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get empty => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 14,
    fontWeight: FontWeight.w300,
  );
}
