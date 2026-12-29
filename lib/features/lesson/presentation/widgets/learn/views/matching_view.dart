import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/matching_board.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/answer_caption.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_network_image.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/quiz_view_props.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class MatchingView extends StatelessWidget {
  const MatchingView({required this.content, required this.state, super.key});

  final MatchingQuiz content;
  final LessonState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LessonBloc>();
    final board = state.answer.board;
    return Column(
      children: [
        const SizedBox(height: 20),
        Text(content.questionText, style: LearnTextStyles.question),
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _MatchingColumn(
                  items: content.topItems,
                  markOf: board.markTop,
                  state: state,
                  onTap: (i) => bloc.add(LessonMatchTopTapped(i)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MatchingColumn(
                  items: content.bottomItems,
                  markOf: board.markBottom,
                  state: state,
                  onTap: (i) => bloc.add(LessonMatchBottomTapped(i)),
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        state.feedbackPanel(
          context,
          wrongHint: 'Cocokkan lagi pasangan yang sesuai',
        ),
      ],
    );
  }
}

class _MatchingColumn extends StatelessWidget {
  const _MatchingColumn({
    required this.items,
    required this.markOf,
    required this.state,
    required this.onTap,
  });

  final List<MediaOption> items;
  final MatchMark Function(int index) markOf;
  final LessonState state;
  final ValueChanged<int> onTap;

  Color _color(MatchMark mark) {
    if (state.hasAnswered) {
      return state.isCorrect ? AppColors.primaryLight : AppColors.error;
    }
    return mark == MatchMark.none ? Colors.transparent : AppColors.primaryLight;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, item) in items.indexed)
          Builder(
            builder: (context) {
              final mark = markOf(index);
              final color = _color(mark);
              final tile = SizedBox(
                height: 155,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: item.mediaUrl == null
                      ? const SizedBox.shrink()
                      : Stack(
                          children: [
                            Positioned.fill(
                              child: LessonNetworkImage(url: item.mediaUrl!),
                            ),
                            AnswerCaption(
                              visible: state.hasAnswered,
                              text: item.text,
                              height: 30,
                              fontSize: 16,
                            ),
                          ],
                        ),
                ),
              );
              return Semantics(
                button: true,
                selected: mark != MatchMark.none,
                child: GestureDetector(
                  onTap: () => onTap(index),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: mark == MatchMark.auto
                        ? DottedBorder(
                            options: RoundedRectDottedBorderOptions(
                              radius: const Radius.circular(15),
                              color: color,
                              strokeWidth: 2,
                              dashPattern: const [6, 4],
                              padding: EdgeInsets.zero,
                            ),
                            child: tile,
                          )
                        : Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: color, width: 2),
                            ),
                            child: tile,
                          ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
