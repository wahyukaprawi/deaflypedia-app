import 'dart:async';

import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson_list/lesson_list_cubit.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/models/lesson_args.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/pages/lesson_list_page.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/list/lesson_list_skeleton.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'lesson_mocks.dart';

void main() {
  late MockWatchLessons watchLessons;

  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  setUp(() => watchLessons = MockWatchLessons());

  Future<void> pump(WidgetTester tester, Stream<List<Lesson>> lessons) async {
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    when(() => watchLessons('warna')).thenAnswer((_) => lessons);
    final cubit = LessonListCubit(watchLessons)..start('warna');
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => BlocProvider.value(
            value: cubit,
            child: const LessonListView(categoryId: 'warna'),
          ),
        ),
        GoRoute(
          path: '/lesson',
          builder: (_, state) =>
              Text('LESSON ${(state.extra! as LessonArgs).lessonId}'),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );
  }

  testWidgets('skeleton selama data belum ada', (tester) async {
    await pump(tester, StreamController<List<Lesson>>().stream);
    await tester.pump();

    expect(find.byType(LessonListSkeleton), findsOneWidget);
    expect(find.text('Kosakata\n Warna'), findsOneWidget);
  });

  testWidgets('menampilkan lesson dengan ikon status', (tester) async {
    await pump(tester, Stream.value(tLessons));
    await tester.pump();

    expect(find.byType(LessonListSkeleton), findsNothing);
    expect(find.text('Pelajaran 1'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
    expect(find.byIcon(Icons.lock), findsOneWidget);
  });

  testWidgets('lesson terkunci menampilkan snackbar', (tester) async {
    await pump(tester, Stream.value(tLessons));
    await tester.pump();

    await tester.tap(find.text('Pelajaran 3'));
    await tester.pump();
    expect(find.text('Pelajaran masih terkunci'), findsOneWidget);
  });

  testWidgets('lesson terbuka membuka halaman belajar', (tester) async {
    await pump(tester, Stream.value(tLessons));
    await tester.pump();

    await tester.tap(find.text('Pelajaran 2'));
    await tester.pumpAndSettle();
    expect(find.text('LESSON lesson_2'), findsOneWidget);
  });
}
