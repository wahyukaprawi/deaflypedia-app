import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/widgets/df_button.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class IntroductionPage extends StatelessWidget {
  const IntroductionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 25, right: 25, bottom: 30),
        child: Column(
          children: [
            const Spacer(),
            const Image(width: 250, image: AssetImage(AppAssets.illustration1)),
            const SizedBox(height: 40),
            Text('Ayo Belajar Bersama!', style: AppTextStyles.heading),
            const SizedBox(height: 8),
            Text(
              'Deaflypedia adalah media pembelajaran interaktif yang menyatukan materi, latihan, dan pembelajaran visual yang menyenangkan!',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textMuted,
                height: 1.8,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 100),
            DfButton(
              label: 'Mulai',
              showArrow: true,
              onPressed: () => context.push(AppRoutes.onboarding),
            ),
          ],
        ),
      ),
    );
  }
}
