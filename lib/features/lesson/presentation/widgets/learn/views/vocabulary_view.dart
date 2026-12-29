import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/common/lesson_pill_button.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_video.dart';
import 'package:material_ui/material_ui.dart';

class VocabularyView extends StatelessWidget {
  const VocabularyView({
    required this.content,
    required this.onNext,
    super.key,
  });

  final VocabularyContent content;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        Text(content.title, style: LearnTextStyles.question),
        const SizedBox(height: 20),
        if (content.videoUrl case final url?)
          SizedBox(
            width: double.infinity,
            height: 275,
            child: LessonVideo(url: url),
          ),
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.vocabularyBorder),
            ),
            alignment: Alignment.center,
            child: Text(content.word, style: LearnTextStyles.question),
          ),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: LessonPillButton(
            label: 'Berikutnya',
            color: AppColors.primary,
            onTap: onNext,
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
