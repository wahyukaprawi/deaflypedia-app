import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Splash. Navigasi ke Intro/Home akan ditentukan oleh AuthBloc
/// (redirect go_router) saat fitur Auth dibuat.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Deaflypedia', style: AppTextStyles.brand)),
    );
  }
}
