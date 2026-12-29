import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson_result/lesson_result_cubit.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/models/lesson_args.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/pages/lesson_result_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'lesson_mocks.dart';

void main() {
  late MockGetNextLesson getNext;
  const lesson = LessonArgs(
    categoryId: 'warna',
    lessonId: 'lesson_1',
    lessonTitle: 'Pelajaran 1',
  );

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(const LessonRef(categoryId: '', lessonId: ''));
  });

  setUp(() => getNext = MockGetNextLesson());

  Future<void> pump(
    WidgetTester tester, {
    required int correct,
    String? next = 'lesson_2',
  }) async {
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/result',
      routes: [
        GoRoute(path: '/home', builder: (_, _) => const Text('HOME')),
        GoRoute(
          path: '/lesson',
          builder: (_, state) =>
              Text('LESSON ${(state.extra! as LessonArgs).lessonId}'),
        ),
        GoRoute(
          path: '/result',
          builder: (_, _) => BlocProvider(
            create: (_) => LessonResultCubit(getNext),
            child: LessonResultView(
              args: LessonResultArgs(
                lesson: lesson,
                correct: correct,
                total: 5,
                nextLessonId: next,
              ),
            ),
          ),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );
  }

  testWidgets('lulus menampilkan lanjutkan belajar', (tester) async {
    when(() => getNext(any()))
        .thenAnswer((_) async => Success<LessonInfo?>(tInfos[1]));
    await pump(tester, correct: 4);

    expect(find.text('80%'), findsOneWidget);
    expect(find.text('Yeay, keren banget!'), findsOneWidget);
    expect(find.text('Ulangi'), findsOneWidget);

    await tester.tap(find.text('Lanjutkan belajar'));
    await tester.pumpAndSettle();
    expect(find.text('LESSON lesson_2'), findsOneWidget);
  });

  testWidgets('lulus di lesson terakhir kembali ke beranda', (tester) async {
    await pump(tester, correct: 5, next: null);

    expect(find.text('Lanjutkan belajar'), findsNothing);
    await tester.tap(find.text('Kembali ke beranda'));
    await tester.pumpAndSettle();
    expect(find.text('HOME'), findsOneWidget);
  });

  testWidgets('tidak lulus menampilkan ulangi', (tester) async {
    await pump(tester, correct: 3);

    expect(find.text('60%'), findsOneWidget);
    expect(find.text('Ayo semangat!'), findsOneWidget);

    await tester.tap(find.text('Ulangi'));
    await tester.pumpAndSettle();
    expect(find.text('LESSON lesson_1'), findsOneWidget);
  });

  testWidgets('lesson berikutnya terkunci menampilkan snackbar', (
    tester,
  ) async {
    when(() => getNext(any()))
        .thenAnswer((_) async => const Success<LessonInfo?>(null));
    await pump(tester, correct: 5);

    await tester.tap(find.text('Lanjutkan belajar'));
    await tester.pump();
    await tester.pump();
    expect(
      find.text('Pelajaran selanjutnya belum tersedia atau masih terkunci'),
      findsOneWidget,
    );
  });
}
