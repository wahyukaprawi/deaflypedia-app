import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_score.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson_result/lesson_result_cubit.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/models/lesson_args.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/models/result_feedback.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/common/lesson_pill_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class LessonResultPage extends StatelessWidget {
  const LessonResultPage({required this.args, super.key});

  final LessonResultArgs args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<LessonResultCubit>(),
      child: LessonResultView(args: args),
    );
  }
}

class LessonResultView extends StatelessWidget {
  const LessonResultView({required this.args, super.key});

  final LessonResultArgs args;

  void _repeat(BuildContext context) =>
      context.pushReplacement(AppRoutes.lesson, extra: args.lesson);

  void _home(BuildContext context) => context.go(AppRoutes.home);

  void _next(BuildContext context) =>
      context.read<LessonResultCubit>().openNextLesson(
        categoryId: args.lesson.categoryId,
        nextLessonId: args.nextLessonId,
      );

  void _onNextLesson(BuildContext context, LessonResultState state) {
    switch (state.status) {
      case NextLessonStatus.found:
        final next = state.nextLesson!;
        context.pushReplacement(
          AppRoutes.lesson,
          extra: LessonArgs(
            categoryId: args.lesson.categoryId,
            lessonId: next.id,
            lessonTitle: next.title,
          ),
        );
      case NextLessonStatus.unavailable:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Pelajaran selanjutnya belum tersedia atau masih terkunci',
            ),
          ),
        );
      case NextLessonStatus.idle || NextLessonStatus.loading:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final score = LessonScore(correct: args.correct, total: args.total);
    final feedback = ResultFeedback.of(passed: score.passed);

    return BlocListener<LessonResultCubit, LessonResultState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onNextLesson,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '${score.percentage}%',
                        style: GoogleFonts.poppins(
                          color: score.passed
                              ? AppColors.primaryLight
                              : AppColors.error,
                          fontSize: 32,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        feedback.title,
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        feedback.subtitle,
                        style: GoogleFonts.poppins(
                          color: AppColors.textMuted,
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),
                      Image(width: 250, image: AssetImage(feedback.imageAsset)),
                    ],
                  ),
                ),
                const SizedBox(height: 60),
                ..._actions(context, score.passed),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _actions(BuildContext context, bool passed) {
    final (primary, secondary) = switch ((passed, args.isLastLesson)) {
      (true, true) => (
        LessonPillButton(
          label: 'Kembali ke beranda',
          color: AppColors.primary,
          onTap: () => _home(context),
        ),
        LessonPillButton.outline(
          label: 'Ulangi',
          onTap: () => _repeat(context),
        ),
      ),
      (true, false) => (
        LessonPillButton(
          label: 'Lanjutkan belajar',
          color: AppColors.primary,
          onTap: () => _next(context),
        ),
        LessonPillButton.outline(
          label: 'Ulangi',
          onTap: () => _repeat(context),
        ),
      ),
      (false, _) => (
        LessonPillButton(
          label: 'Ulangi',
          color: AppColors.errorDark,
          onTap: () => _repeat(context),
        ),
        LessonPillButton.outline(
          label: 'Kembali ke beranda',
          onTap: () => _home(context),
        ),
      ),
    };
    return [primary, const SizedBox(height: 8), secondary];
  }
}
