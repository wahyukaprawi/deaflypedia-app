import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_next_lesson_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'lesson_result_state.dart';

class LessonResultCubit extends Cubit<LessonResultState> {
  LessonResultCubit(this._getNextLesson) : super(const LessonResultState());

  final GetNextLessonUseCase _getNextLesson;

  Future<void> openNextLesson({
    required String categoryId,
    required String? nextLessonId,
  }) async {
    if (state.status == NextLessonStatus.loading) return;
    if (nextLessonId == null) {
      emit(const LessonResultState(status: NextLessonStatus.unavailable));
      return;
    }
    emit(const LessonResultState(status: NextLessonStatus.loading));

    final result = await _getNextLesson(
      LessonRef(categoryId: categoryId, lessonId: nextLessonId),
    );
    emit(
      result.when(
        success: (lesson) => lesson == null
            ? const LessonResultState(status: NextLessonStatus.unavailable)
            : LessonResultState(
                status: NextLessonStatus.found,
                nextLesson: lesson,
              ),
        failure: (_) =>
            const LessonResultState(status: NextLessonStatus.unavailable),
      ),
    );
  }
}
