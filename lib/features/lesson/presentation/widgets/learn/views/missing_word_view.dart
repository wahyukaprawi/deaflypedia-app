import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/answer_caption.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_video.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/quiz_view_props.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class MissingWordView extends StatelessWidget {
  const MissingWordView({
    required this.content,
    required this.state,
    super.key,
  });

  final MissingWordQuiz content;
  final LessonState state;

  Color get _resultColor =>
      state.isCorrect ? AppColors.primaryLight : AppColors.error;

  List<InlineSpan> _phrase(LessonBloc bloc) {
    final parts = content.phrase.split(MissingWordQuiz.blank);
    final word = state.answer.blankWord;
    return [
      for (var i = 0; i < parts.length; i++) ...[
        TextSpan(text: parts[i], style: LearnTextStyles.word()),
        if (i != parts.length - 1)
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: word != null
                  ? GestureDetector(
                      key: ValueKey(word),
                      onTap: () => bloc.add(const LessonBlankSelected(null)),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: state.hasAnswered
                              ? _resultColor
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: state.hasAnswered
                                ? _resultColor
                                : AppColors.chipBorder,
                          ),
                        ),
                        child: Text(
                          word,
                          style: LearnTextStyles.word(
                            color: state.hasAnswered
                                ? AppColors.white
                                : AppColors.black,
                          ),
                        ),
                      ),
                    )
                  : Container(
                      key: const ValueKey('placeholder'),
                      height: 2,
                      width: 60,
                      margin: const EdgeInsets.only(top: 20, right: 5, left: 5),
                      color: AppColors.blankLine,
                    ),
            ),
          ),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LessonBloc>();
    return Column(
      children: [
        const SizedBox(height: 20),
        Text(content.questionText, style: LearnTextStyles.question),
        const SizedBox(height: 20),
        if (content.videoUrl case final url?)
          VideoWithCaption(
            video: LessonVideo(url: url),
            showAnswer: state.hasAnswered,
            answer: content.correctText,
          ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: RichText(
              key: ValueKey(state.answer.blankWord),
              textAlign: TextAlign.center,
              text: TextSpan(children: _phrase(bloc)),
            ),
          ),
        ),
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              for (final option in content.options)
                if (state.answer.blankWord == option)
                  Padding(
                    padding: const EdgeInsets.only(top: 1.5),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 9.4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.chipPlaceholder,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: ExcludeSemantics(
                        child: Text(
                          option,
                          style: LearnTextStyles.word(
                            color: Colors.transparent,
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  ChoiceChip(
                    padding: EdgeInsets.zero,
                    showCheckmark: false,
                    label: Text(option, style: LearnTextStyles.word()),
                    selected: false,
                    onSelected: (_) => bloc.add(LessonBlankSelected(option)),
                    labelPadding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 5,
                    ),
                    selectedColor: AppColors.white,
                    backgroundColor: AppColors.white,
                    side: BorderSide(
                      color:
                          state.hasAnswered &&
                              !state.isCorrect &&
                              option == content.correctText
                          ? AppColors.primaryLight
                          : AppColors.chipBorder,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
            ],
          ),
        ),
        const Spacer(),
        state.feedbackPanel(context),
      ],
    );
  }
}
