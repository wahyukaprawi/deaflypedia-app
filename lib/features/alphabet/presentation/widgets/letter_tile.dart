import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class LetterTile extends StatelessWidget {
  const LetterTile({required this.letter, required this.onTap, super.key});

  final String letter;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Semantics(
      button: true,
      label: 'Huruf $letter',
      excludeSemantics: true,
      child: InkWell(
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        onTap: onTap,
        child: Container(
          width: size.width * 0.15,
          height: size.height * 0.07,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.alphabetTile,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            letter,
            style: GoogleFonts.fuzzyBubbles(
              color: AppColors.white,
              fontSize: 38,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
