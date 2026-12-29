import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Home', style: AppTextStyles.heading)),
    );
  }
}
