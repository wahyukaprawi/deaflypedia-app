import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

abstract final class LearnTextStyles {
  static TextStyle get question => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 20,
    fontWeight: FontWeight.w300,
  );

  static TextStyle get questionBold => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static TextStyle caption(double size) => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: size,
    fontWeight: FontWeight.w300,
  );

  static TextStyle option(Color color) => GoogleFonts.poppins(
    color: color,
    fontSize: 20,
    fontWeight: FontWeight.w300,
  );

  static TextStyle word({Color color = AppColors.black}) => GoogleFonts.poppins(
    color: color,
    fontSize: 18,
    fontWeight: FontWeight.w300,
  );

  static TextStyle get timer =>
      GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700);

  static TextStyle feedbackTitle(Color color) => GoogleFonts.poppins(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: color,
  );

  static TextStyle feedbackBody(Color color) => GoogleFonts.poppins(
    fontSize: 13,
    fontWeight: FontWeight.w300,
    color: color,
  );

  static TextStyle get message => GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 14,
    fontWeight: FontWeight.w300,
  );
}
