import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/answer_caption.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_video.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/choice_option_style.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/quiz_view_props.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class TextChoiceView extends StatelessWidget {
  const TextChoiceView({required this.content, required this.state, super.key});

  final TextChoiceQuiz content;
  final LessonState state;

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
        const SizedBox(height: 30),
        for (final (index, option) in content.options.indexed)
          Builder(
            builder: (context) {
              final style = ChoiceOptionStyle(
                index: index,
                selected: state.answer.selectedOption,
                correctIndex: content.correctIndex,
                answered: state.hasAnswered,
              );
              return Semantics(
                button: true,
                selected: state.answer.selectedOption == index,
                child: GestureDetector(
                  onTap: () => bloc.add(LessonOptionSelected(index)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: style.background,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: style.border),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        option,
                        style: LearnTextStyles.option(style.text),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        const Spacer(),
        state.feedbackPanel(context),
      ],
    );
  }
}
