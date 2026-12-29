import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/answer_caption.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/learn_text_styles.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_video.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/views/quiz_view_props.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class InputWordView extends StatefulWidget {
  const InputWordView({required this.content, required this.state, super.key});

  final InputWordQuiz content;
  final LessonState state;

  @override
  State<InputWordView> createState() => _InputWordViewState();
}

class _InputWordViewState extends State<InputWordView> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _focusNode
      ..removeListener(_refresh)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final content = widget.content;
    final text = _controller.text;
    final answered = state.hasAnswered;
    final inputStyle = GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w300,
    );

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: IntrinsicHeight(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Text(content.questionText, style: LearnTextStyles.question),
                const SizedBox(height: 20),
                if (content.videoUrl case final url?)
                  VideoWithCaption(
                    video: LessonVideo(url: url),
                    showAnswer: answered,
                    answer: content.correctAnswer,
                  ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        if (text.isNotEmpty || answered)
                          CustomPaint(
                            painter: _TextBackgroundPainter(
                              text: text,
                              textStyle: inputStyle,
                              color: answered
                                  ? (state.isCorrect
                                        ? AppColors.primaryLight
                                        : AppColors.error)
                                  : AppColors.track,
                            ),
                          ),
                        if (text.isEmpty && !answered && !_focusNode.hasFocus)
                          Positioned.fill(
                            child: Align(
                              child: Container(
                                width: 110,
                                height: 35,
                                decoration: BoxDecoration(
                                  color: AppColors.track,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                            ),
                          ),
                        TextFormField(
                          controller: _controller,
                          focusNode: _focusNode,
                          enabled: !answered,
                          keyboardType: TextInputType.text,
                          cursorColor: AppColors.primary,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color: answered
                                ? AppColors.white
                                : text.isNotEmpty
                                ? AppColors.black
                                : AppColors.textHint,
                          ),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 12,
                            ),
                            filled: true,
                            fillColor: Colors.transparent,
                            hintText: _focusNode.hasFocus || text.isNotEmpty
                                ? ''
                                : 'ketik disini',
                            hintStyle: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textHint,
                            ),
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                          ),
                          onChanged: (value) {
                            setState(() {});
                            context.read<LessonBloc>().add(
                              LessonInputChanged(value),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                state.feedbackPanel(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TextBackgroundPainter extends CustomPainter {
  _TextBackgroundPainter({
    required this.text,
    required this.textStyle,
    required this.color,
  });

  final String text;
  final TextStyle textStyle;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (text.isEmpty) return;
    final painter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    final rect = Rect.fromCenter(
      center: Offset(size.width / 2 - 1.5, size.height / 2),
      width: painter.width + 22,
      height: painter.height + 8,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(3)),
      Paint()..color = color,
    );
    painter.dispose();
  }

  @override
  bool shouldRepaint(covariant _TextBackgroundPainter oldDelegate) =>
      oldDelegate.text != text ||
      oldDelegate.color != color ||
      oldDelegate.textStyle != textStyle;
}
