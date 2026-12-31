import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/widgets/df_button.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class NoConnectionSheet extends StatelessWidget {
  const NoConnectionSheet({required this.onConfirm, super.key});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(25, 8, 25, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 108,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 28),
              const Image(
                image: AssetImage(AppAssets.noConnection),
                width: 220,
                height: 190,
                excludeFromSemantics: true,
              ),
              const SizedBox(height: 24),
              Semantics(
                header: true,
                child: Text(
                  'Koneksi internetmu terputus',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Periksa kembali koneksi internet dengan cek ulang Paket Data, '
                'WiFi atau Jaringanmu.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              DfButton(label: 'OK', onPressed: onConfirm),
            ],
          ),
        ),
      ),
    );
  }
}
