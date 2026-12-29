import 'dart:async';

import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class DfTopToast {
  DfTopToast({
    required this.icon,
    required this.iconSize,
    required this.message,
    required this.width,
  });

  final String icon;
  final double iconSize;
  final String message;
  final double width;

  OverlayEntry? _entry;
  Timer? _timer;

  bool get isVisible => _entry != null;

  void show(BuildContext context) {
    if (isVisible) return;
    final entry = OverlayEntry(
      builder: (_) => _DfTopToastView(
        icon: icon,
        iconSize: iconSize,
        message: message,
        width: width,
      ),
    );
    Overlay.of(context).insert(entry);
    _entry = entry;
    _timer = Timer(const Duration(seconds: 3), hide);
  }

  void hide() {
    _timer?.cancel();
    _timer = null;
    _entry?.remove();
    _entry = null;
  }
}

class _DfTopToastView extends StatelessWidget {
  const _DfTopToastView({
    required this.icon,
    required this.iconSize,
    required this.message,
    required this.width,
  });

  final String icon;
  final double iconSize;
  final String message;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 85,
      left: (MediaQuery.sizeOf(context).width - width) / 2,
      child: Semantics(
        liveRegion: true,
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: width,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(3),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(
                  width: iconSize,
                  height: iconSize,
                  image: AssetImage(icon),
                ),
                const SizedBox(width: 5),
                Container(width: 1, height: 18, color: AppColors.primaryLight),
                const SizedBox(width: 5),
                Text(
                  message,
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
