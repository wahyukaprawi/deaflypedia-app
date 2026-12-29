import 'dart:async';

import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class BonusToast {
  OverlayEntry? _entry;
  Timer? _timer;

  bool get isVisible => _entry != null;

  void show(BuildContext context) {
    if (isVisible) return;
    final entry = OverlayEntry(builder: (_) => const _BonusToastView());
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

class _BonusToastView extends StatelessWidget {
  const _BonusToastView();

  static const double width = 254;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 85,
      left: (MediaQuery.sizeOf(context).width - width) / 2,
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
              const Image(
                width: 20,
                height: 20,
                image: AssetImage(AppAssets.icParty),
              ),
              const SizedBox(width: 5),
              Container(width: 1, height: 18, color: AppColors.primaryLight),
              const SizedBox(width: 5),
              Text(
                'Yeay! Kamu dapat 15 XP hari ini!',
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
    );
  }
}
