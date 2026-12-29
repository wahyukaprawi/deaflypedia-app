import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class AnswerCaption extends StatelessWidget {
  const AnswerCaption({
    required this.visible,
    required this.text,
    this.height = 35,
    this.fontSize = 18,
    super.key,
  });

  final bool visible;
  final String text;
  final double height;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        height: height,
        color: visible
            ? AppColors.white.withValues(alpha: 0.7)
            : Colors.transparent,
        alignment: Alignment.center,
        child: Text(
          visible ? text : '',
          style: LearnTextStyles.caption(fontSize),
        ),
      ),
    );
  }
}

class VideoWithCaption extends StatelessWidget {
  const VideoWithCaption({
    required this.video,
    required this.showAnswer,
    required this.answer,
    super.key,
  });

  final Widget video;
  final bool showAnswer;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 275,
      child: Stack(
        children: [
          Positioned.fill(child: video),
          AnswerCaption(visible: showAnswer, text: answer),
        ],
      ),
    );
  }
}
