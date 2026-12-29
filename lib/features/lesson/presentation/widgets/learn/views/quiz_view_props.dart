import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/quiz_feedback_panel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

extension LessonFeedbackPanel on LessonState {
  Widget feedbackPanel(BuildContext context, {String? wrongHint}) {
    final bloc = context.read<LessonBloc>();
    return QuizFeedbackPanel(
      hasAnswered: hasAnswered,
      isCorrect: isCorrect,
      isLast: isLast,
      canCheck: canCheck,
      wrongHint: wrongHint,
      onCheck: () => bloc.add(const LessonAnswerChecked()),
      onNext: () => bloc.add(const LessonNextPressed()),
    );
  }
}
