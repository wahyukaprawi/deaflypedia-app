import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class TabPlaceholder extends StatelessWidget {
  const TabPlaceholder({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(title, style: AppTextStyles.heading));
  }
}
