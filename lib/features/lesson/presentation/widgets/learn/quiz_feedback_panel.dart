import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/common/lesson_pill_button.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class QuizFeedbackPanel extends StatelessWidget {
  const QuizFeedbackPanel({
    required this.hasAnswered,
    required this.isCorrect,
    required this.isLast,
    required this.canCheck,
    required this.onCheck,
    required this.onNext,
    this.wrongHint,
    super.key,
  });

  final bool hasAnswered;
  final bool isCorrect;
  final bool isLast;
  final bool canCheck;
  final VoidCallback onCheck;
  final VoidCallback onNext;
  final String? wrongHint;

  @override
  Widget build(BuildContext context) {
    final accent = isCorrect ? AppColors.primaryLight : AppColors.error;
    return Container(
      padding: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        color: !hasAnswered
            ? AppColors.white
            : isCorrect
            ? AppColors.primarySoft
            : AppColors.errorSoft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasAnswered)
            Semantics(
              liveRegion: true,
              child: Padding(
                padding: const EdgeInsets.only(left: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image(
                          width: 16,
                          height: 16,
                          image: AssetImage(
                            isCorrect
                                ? AppAssets.icCircleCheck
                                : AppAssets.icCircleClose,
                          ),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          isCorrect ? 'Benar!' : 'Salah!',
                          style: LearnTextStyles.feedbackTitle(accent),
                        ),
                      ],
                    ),
                    Text(
                      isCorrect
                          ? 'Anda menjawab dengan tepat!'
                          : 'Jawaban Anda belum tepat!',
                      style: LearnTextStyles.feedbackBody(AppColors.black),
                    ),
                    if (!isCorrect && wrongHint != null)
                      Text(
                        wrongHint!,
                        style: LearnTextStyles.feedbackBody(AppColors.error),
                      ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: hasAnswered
                ? LessonPillButton(
                    label: isLast ? 'Selesai' : 'Berikutnya',
                    color: isCorrect ? AppColors.primary : AppColors.errorDark,
                    onTap: onNext,
                  )
                : LessonPillButton(
                    label: 'Cek',
                    color: AppColors.primary,
                    onTap: canCheck ? onCheck : null,
                  ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
