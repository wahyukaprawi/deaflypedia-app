import 'dart:async';

import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_content.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_detail.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_score.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson_submission.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/models/lesson_args.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/pages/lesson_page.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/learn/lesson_content_skeleton.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'lesson_mocks.dart';

void main() {
  late MockGetLessonDetail getDetail;
  late MockSubmitLessonResult submit;
  late StreamController<int> ticks;
  const ref = LessonRef(categoryId: 'warna', lessonId: 'lesson_1');
  const args = LessonArgs(
    categoryId: 'warna',
    lessonId: 'lesson_1',
    lessonTitle: 'Pelajaran 1',
  );

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(
      const LessonSubmission(
        categoryId: '',
        lessonId: '',
        score: LessonScore(correct: 0, total: 0),
        isyaratCount: 0,
        nextLessonId: null,
      ),
    );
  });

  setUp(() {
    getDetail = MockGetLessonDetail();
    submit = MockSubmitLessonResult();
  });

  Future<void> pump(
    WidgetTester tester, {
    Future<Result<LessonDetail>> Function()? detail,
  }) async {
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    ticks = StreamController<int>.broadcast();
    addTearDown(ticks.close);
    when(() => getDetail(ref))
        .thenAnswer((_) => detail?.call() ?? Future.value(Success(tDetail)));

    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => TextButton(
            onPressed: () => context.push('/lesson'),
            child: const Text('BUKA'),
          ),
        ),
        GoRoute(
          path: '/lesson',
          builder: (_, _) => BlocProvider(
            create: (_) => LessonBloc(
              lesson: ref,
              getLessonDetail: getDetail,
              submitLessonResult: submit,
              ticker: (_) => ticks.stream,
            )..add(const LessonStarted()),
            child: const LessonView(args: args),
          ),
        ),
        GoRoute(
          path: '/lesson-result',
          builder: (_, state) {
            final result = state.extra! as LessonResultArgs;
            return Text('HASIL ${result.correct}/${result.total}');
          },
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );
    await tester.tap(find.text('BUKA'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> tapAndPump(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('skeleton selama konten dimuat', (tester) async {
    final completer = Completer<Result<LessonDetail>>();
    await pump(tester, detail: () => completer.future);

    expect(find.byType(LessonContentSkeleton), findsOneWidget);
    completer.complete(Success(tDetail));
    await tester.pump();
    expect(find.byType(LessonContentSkeleton), findsNothing);
  });

  testWidgets('alur lengkap sampai halaman hasil', (tester) async {
    when(() => submit(any())).thenAnswer((_) async => const Success(null));
    await pump(tester);

    expect(find.text('Ayah'), findsOneWidget);
    expect(find.text('30'), findsNothing);
    await tapAndPump(tester, 'Berikutnya');

    expect(find.text('Apa arti isyarat ini?'), findsOneWidget);
    expect(find.text('30'), findsOneWidget);
    await tapAndPump(tester, 'Cek');
    expect(find.text('Benar!'), findsNothing);

    await tapAndPump(tester, 'Ibu');
    await tapAndPump(tester, 'Cek');
    expect(find.text('Benar!'), findsOneWidget);
    expect(find.text('Anda menjawab dengan tepat!'), findsOneWidget);
    await tapAndPump(tester, 'Berikutnya');

    await tester.enterText(find.byType(TextFormField), 'adik');
    await tester.pump();
    await tapAndPump(tester, 'Cek');
    expect(find.text('Salah!'), findsOneWidget);

    await tapAndPump(tester, 'Selesai');
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('HASIL 1/2'), findsOneWidget);
  });

  testWidgets('waktu habis menampilkan salah', (tester) async {
    await pump(tester);
    await tapAndPump(tester, 'Berikutnya');

    ticks.add(5);
    await tester.pump();
    expect(find.text('5'), findsOneWidget);

    ticks.add(0);
    await tester.pump();
    await tester.pump();
    expect(find.text('Salah!'), findsOneWidget);
  });

  testWidgets('tombol tutup dan back menampilkan dialog keluar', (
    tester,
  ) async {
    await pump(tester);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Keluar Pembelajaran'), findsOneWidget);
    await tester.tap(find.text('Lanjut belajar'));
    await tester.pumpAndSettle();
    expect(find.text('Ayah'), findsOneWidget);

    final popped = await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(popped, isTrue);
    expect(find.text('Keluar Pembelajaran'), findsOneWidget);
    await tester.tap(find.text('Keluar'));
    await tester.pumpAndSettle();
    expect(find.text('BUKA'), findsOneWidget);
  });

  testWidgets('kata rumpang bisa dipilih dan dibatalkan', (tester) async {
    await pump(
      tester,
      detail: () async => const Success(
        LessonDetail(
          categoryId: 'warna',
          lessonId: 'lesson_1',
          nextLessonId: null,
          contents: [
            MissingWordQuiz(
              questionText: 'Lengkapi kalimat',
              phrase: 'Saya _____ ayah',
              options: ['sayang', 'benci'],
              correctIndex: 0,
            ),
          ],
        ),
      ),
    );

    await tapAndPump(tester, 'sayang');
    expect(find.text('sayang'), findsNWidgets(2));
    await tester.tap(find.text('sayang').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('sayang'), findsOneWidget);

    await tapAndPump(tester, 'sayang');
    await tapAndPump(tester, 'Cek');
    expect(find.text('Benar!'), findsOneWidget);
  });
}
