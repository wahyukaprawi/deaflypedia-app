import 'dart:convert';

import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/widgets/df_button.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingFinishPage extends StatelessWidget {
  const OnboardingFinishPage({required this.username, super.key});

  final String username;

  static const List<String> _encodedNames = [
    'c3lpZmE=',
    'Y2lwYQ==',
    'Y2lwYWE=',
  ];

  static List<String> get _specialNames =>
      _encodedNames.map((e) => utf8.decode(base64.decode(e))).toList();

  static String capitalize(String text) => text
      .split(' ')
      .map((word) {
        if (word.isEmpty) return '';
        return word[0].toUpperCase() + word.substring(1).toLowerCase();
      })
      .join(' ');

  @override
  Widget build(BuildContext context) {
    final mutedStyle = AppTextStyles.caption.copyWith(
      color: AppColors.textMuted,
    );

    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 25, right: 25, bottom: 30),
            child: Column(
              children: [
                const Spacer(),
                const Image(
                  width: 250,
                  image: AssetImage(AppAssets.illustration2),
                ),
                const SizedBox(height: 40),
                Text(
                  'Selamat Datang, ${capitalize(username)}!',
                  style: AppTextStyles.heading,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  'Kami sangat senang Anda bergabung bersama\nkami dalam misi memperkaya kosakata\nmelalui Deaflypedia.',
                  style: mutedStyle.copyWith(height: 1.8),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 100),
                DfButton(
                  label: 'Mulai Sekarang',
                  showArrow: true,
                  onPressed: () => context.go(AppRoutes.home),
                ),
              ],
            ),
          ),
          if (_specialNames.contains(username.toLowerCase()))
            Positioned(
              top: 70,
              right: 20,
              child: Text(
                'halo kerucill',
                style: mutedStyle.copyWith(fontSize: 14),
              ),
            ),
        ],
      ),
    );
  }
}
