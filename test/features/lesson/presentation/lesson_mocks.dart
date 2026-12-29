import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_next_lesson_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/submit_lesson_result_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/watch_lessons_usecase.dart';
import 'package:mocktail/mocktail.dart';

class MockWatchLessons extends Mock implements WatchLessonsUseCase {}

class MockGetNextLesson extends Mock implements GetNextLessonUseCase {}

class MockGetLessonDetail extends Mock implements GetLessonDetailUseCase {}

class MockSubmitLessonResult extends Mock
    implements SubmitLessonResultUseCase {}
