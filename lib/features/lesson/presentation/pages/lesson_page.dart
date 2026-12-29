import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/widgets/df_loading.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/models/lesson_args.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/exit_lesson_dialog.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_content_skeleton.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_header.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_timer_ring.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/input_word_view.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/matching_view.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/media_choice_view.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/missing_word_view.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/text_choice_view.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/vocabulary_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LessonPage extends StatelessWidget {
  const LessonPage({required this.args, super.key});

  final LessonArgs args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<LessonBloc>(
        param1: LessonRef(categoryId: args.categoryId, lessonId: args.lessonId),
      )..add(const LessonStarted()),
      child: LessonView(args: args),
    );
  }
}

class LessonView extends StatefulWidget {
  const LessonView({required this.args, super.key});

  final LessonArgs args;

  @override
  State<LessonView> createState() => _LessonViewState();
}

class _LessonViewState extends State<LessonView> {
  bool _loadingShown = false;

  Future<void> _confirmExit() async {
    final leave = await ExitLessonDialog.show(context);
    if (leave && mounted) Navigator.of(context).pop();
  }

  void _onStatusChanged(BuildContext context, LessonState state) {
    if (state.status == LessonStatus.submitting) {
      FocusScope.of(context).unfocus();
      _loadingShown = true;
      DfLoading.show(context);
      return;
    }
    if (_loadingShown) {
      _loadingShown = false;
      Navigator.of(context, rootNavigator: true).pop();
    }
    switch (state.status) {
      case LessonStatus.completed:
        final detail = state.detail!;
        context.pushReplacement(
          AppRoutes.lessonResult,
          extra: LessonResultArgs(
            lesson: widget.args,
            correct: state.correctCount,
            total: detail.quizCount,
            nextLessonId: detail.nextLessonId,
          ),
        );
      case LessonStatus.submitFailed:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menyimpan progress: ${state.errorMessage}'),
          ),
        );
      case LessonStatus.loading ||
          LessonStatus.failure ||
          LessonStatus.ready ||
          LessonStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmExit();
      },
      child: BlocListener<LessonBloc, LessonState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: _onStatusChanged,
        child: Scaffold(
          backgroundColor: AppColors.white,
          body: BlocBuilder<LessonBloc, LessonState>(
            builder: (context, state) => Column(
              children: [
                const SizedBox(height: 50),
                LessonHeader(
                  progress: state.progress,
                  onClose: _confirmExit,
                  timer: state.isQuiz
                      ? LessonTimerRing(
                          timeLeft: state.timeLeft,
                          total: LessonBloc.secondsPerQuiz,
                          running: !state.hasAnswered,
                        )
                      : null,
                ),
                Expanded(child: _content(context, state)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, LessonState state) {
    if (state.status == LessonStatus.loading) {
      return const LessonContentSkeleton();
    }
    if (state.status == LessonStatus.failure) {
      return Center(
        child: Text(state.errorMessage ?? '', style: LearnTextStyles.message),
      );
    }
    final current = state.current;
    final key = ValueKey(state.index);
    return switch (current) {
      null => const Center(child: Text('Tidak ada konten tersedia')),
      final VocabularyContent c => VocabularyView(
        key: key,
        content: c,
        onNext: () => context.read<LessonBloc>().add(const LessonNextPressed()),
      ),
      final TextChoiceQuiz c => TextChoiceView(
        key: key,
        content: c,
        state: state,
      ),
      final GifChoiceQuiz c => GifChoiceView(
        key: key,
        content: c,
        state: state,
      ),
      final ImageChoiceQuiz c => ImageChoiceView(
        key: key,
        content: c,
        state: state,
      ),
      final MatchingQuiz c => MatchingView(key: key, content: c, state: state),
      final MissingWordQuiz c => MissingWordView(
        key: key,
        content: c,
        state: state,
      ),
      final InputWordQuiz c => InputWordView(
        key: key,
        content: c,
        state: state,
      ),
    };
  }
}
