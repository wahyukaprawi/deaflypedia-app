import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:deaflypedia_v2/core/util/text_format.dart';
import 'package:material_ui/material_ui.dart';

class LessonListPage extends StatelessWidget {
  const LessonListPage({required this.categoryId, super.key});

  final String categoryId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text(capitalizeWords(categoryId), style: AppTextStyles.heading),
      ),
    );
  }
}
