import 'dart:async';

import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/watch_lessons_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'lesson_list_state.dart';

class LessonListCubit extends Cubit<LessonListState> {
  LessonListCubit(this._watchLessons) : super(const LessonListState());

  final WatchLessonsUseCase _watchLessons;
  StreamSubscription<List<Lesson>>? _subscription;

  void start(String categoryId) {
    _subscription ??= _watchLessons(categoryId).listen(
      (lessons) => emit(LessonListState(lessons: lessons)),
      onError: (Object error) =>
          emit(LessonListState(errorMessage: 'Terjadi kesalahan $error')),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
