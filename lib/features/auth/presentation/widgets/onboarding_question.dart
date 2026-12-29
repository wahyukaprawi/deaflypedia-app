import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingQuestion extends StatelessWidget {
  const OnboardingQuestion({
    required this.title,
    required this.subtitle,
    required this.child,
    super.key,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: AppTextStyles.title, textAlign: TextAlign.center),
          const SizedBox(height: 10),
          Text(subtitle, style: AppTextStyles.caption),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }
}

TextStyle get onboardingInputStyle =>
    AppTextStyles.body.copyWith(decoration: TextDecoration.none);
