import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/answer_caption.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_network_image.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_video.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/choice_option_style.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/quiz_view_props.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class _MediaOptionTile extends StatelessWidget {
  const _MediaOptionTile({
    required this.option,
    required this.style,
    required this.selected,
    required this.onTap,
    required this.captionHeight,
    required this.captionSize,
    required this.alwaysCaptionBox,
  });

  final MediaOption option;
  final ChoiceOptionStyle style;
  final bool selected;
  final VoidCallback onTap;
  final double captionHeight;
  final double captionSize;
  final bool alwaysCaptionBox;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: style.answered ? option.text : null,
      child: GestureDetector(
        onTap: onTap,
        child: Material(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: style.border, width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (option.mediaUrl case final url?)
                Positioned.fill(child: LessonNetworkImage(url: url)),
              ChoiceBadge(style: style),
              if (alwaysCaptionBox || style.answered)
                AnswerCaption(
                  visible: style.answered,
                  text: option.text,
                  height: captionHeight,
                  fontSize: captionSize,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class GifChoiceView extends StatelessWidget {
  const GifChoiceView({required this.content, required this.state, super.key});

  final GifChoiceQuiz content;
  final LessonState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LessonBloc>();
    return Column(
      children: [
        const SizedBox(height: 20),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Pilih mana kata ',
                style: LearnTextStyles.question,
              ),
              TextSpan(
                text: content.questionText,
                style: LearnTextStyles.questionBold,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: GridView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 25,
                mainAxisExtent: 215,
              ),
              itemCount: content.options.length,
              itemBuilder: (context, index) => _MediaOptionTile(
                option: content.options[index],
                style: ChoiceOptionStyle(
                  index: index,
                  selected: state.answer.selectedOption,
                  correctIndex: content.correctIndex,
                  answered: state.hasAnswered,
                ),
                selected: state.answer.selectedOption == index,
                onTap: () => bloc.add(LessonOptionSelected(index)),
                captionHeight: 35,
                captionSize: 18,
                alwaysCaptionBox: true,
              ),
            ),
          ),
        ),
        state.feedbackPanel(context),
      ],
    );
  }
}

class ImageChoiceView extends StatelessWidget {
  const ImageChoiceView({
    required this.content,
    required this.state,
    super.key,
  });

  final ImageChoiceQuiz content;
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
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: GridView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisExtent: 155,
              ),
              itemCount: content.options.length,
              itemBuilder: (context, index) => _MediaOptionTile(
                option: content.options[index],
                style: ChoiceOptionStyle(
                  index: index,
                  selected: state.answer.selectedOption,
                  correctIndex: content.correctIndex,
                  answered: state.hasAnswered,
                ),
                selected: state.answer.selectedOption == index,
                onTap: () => bloc.add(LessonOptionSelected(index)),
                captionHeight: 30,
                captionSize: 16,
                alwaysCaptionBox: false,
              ),
            ),
          ),
        ),
        state.feedbackPanel(context),
      ],
    );
  }
}
