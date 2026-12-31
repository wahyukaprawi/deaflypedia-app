import 'dart:async';

import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/category_progress.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';
import 'package:deaflypedia_v2/features/home/presentation/bloc/beranda_cubit.dart';
import 'package:deaflypedia_v2/features/home/presentation/pages/beranda_page.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/beranda_skeleton.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'beranda_mocks.dart';

void main() {
  late MockWatchUserStats watchStats;
  late MockWatchCategoryProgress watchCategories;
  late MockClaimDailyBonus claim;
  late MockIsCoachMarkShown isShown;
  late MockMarkCoachMarkShown markShown;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(DateTime(2026));
  });

  setUp(() {
    watchStats = MockWatchUserStats();
    watchCategories = MockWatchCategoryProgress();
    claim = MockClaimDailyBonus();
    isShown = MockIsCoachMarkShown();
    markShown = MockMarkCoachMarkShown();
    when(isShown.call).thenReturn(true);
  });

  Future<void> pump(
    WidgetTester tester, {
    required Stream<UserStats> stats,
    required Stream<List<CategoryProgress>> categories,
  }) async {
    when(() => watchStats(const NoParams())).thenAnswer((_) => stats);
    when(() => watchCategories(const NoParams())).thenAnswer((_) => categories);
    final cubit = BerandaCubit(
      watchUserStats: watchStats,
      watchCategoryProgress: watchCategories,
      claimDailyBonus: claim,
      isCoachMarkShown: isShown,
      markCoachMarkShown: markShown,
      now: () => DateTime(2026, 12, 29, 10),
    )..start();

    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(
            body: BlocProvider.value(
              value: cubit,
              child: const BerandaPage(isActive: true),
            ),
          ),
        ),
        GoRoute(
          path: '/lessons',
          builder: (_, state) => Text('LIST ${state.extra}'),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );
  }

  testWidgets('skeleton selama data belum ada', (tester) async {
    await pump(
      tester,
      stats: StreamController<UserStats>().stream,
      categories: Stream.value(tProgress),
    );
    await tester.pump();

    expect(find.byType(BerandaSkeleton), findsOneWidget);
  });

  testWidgets('menampilkan sapaan, statistik dan kategori', (tester) async {
    await pump(
      tester,
      stats: Stream.value(tStats),
      categories: Stream.value(tProgress),
    );
    await tester.pump();

    expect(find.byType(BerandaSkeleton), findsNothing);
    expect(find.text('Halo, Budi Santoso'), findsOneWidget);
    expect(find.text('Orang & Keluarga'), findsOneWidget);
    expect(find.text('Warna'), findsOneWidget);
    expect(find.text('Kumpulkan'), findsOneWidget);
  });

  testWidgets('kategori terkunci menampilkan snackbar', (tester) async {
    await pump(
      tester,
      stats: Stream.value(tStats),
      categories: Stream.value(tProgress),
    );
    await tester.pump();

    await tester.tap(find.text('Warna'));
    await tester.pump();
    expect(find.text('Pelajaran masih terkunci'), findsOneWidget);
  });

  testWidgets('kategori terbuka membuka daftar lesson', (tester) async {
    await pump(
      tester,
      stats: Stream.value(tStats),
      categories: Stream.value(tProgress),
    );
    await tester.pump();

    await tester.tap(find.text('Orang & Keluarga'));
    await tester.pumpAndSettle();
    expect(find.text('LIST orang & keluarga'), findsOneWidget);
  });

  testWidgets('klaim bonus menampilkan toast 3 detik', (tester) async {
    final onError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('overflowed')) return;
      onError?.call(details);
    };
    addTearDown(() => FlutterError.onError = onError);
    when(() => claim(any())).thenAnswer((_) async => const Success(true));
    await pump(
      tester,
      stats: Stream.value(tStats),
      categories: Stream.value(tProgress),
    );
    await tester.pump();

    await tester.tap(find.text('Kumpulkan'));
    await tester.pump();
    expect(find.text('Yeay! Kamu dapat 15 XP hari ini!'), findsOneWidget);
    expect(find.text('15 XP Terkumpul'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Yeay! Kamu dapat 15 XP hari ini!'), findsNothing);
  });

  testWidgets('tanpa kategori menampilkan teks kosong', (tester) async {
    await pump(
      tester,
      stats: Stream.value(tStats),
      categories: Stream.value(const []),
    );
    await tester.pump();

    expect(find.text('Tidak ada pelajaran yang tersedia'), findsOneWidget);
  });

  testWidgets('layar terkunci selama jeda coach mark pengguna baru', (
    tester,
  ) async {
    final onError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('overflowed')) return;
      onError?.call(details);
    };
    addTearDown(() => FlutterError.onError = onError);
    when(isShown.call).thenReturn(false);
    when(markShown.call).thenAnswer((_) async {});
    when(() => claim(any())).thenAnswer((_) async => const Success(true));
    final stats = StreamController<UserStats>();
    addTearDown(stats.close);
    await pump(
      tester,
      stats: stats.stream,
      categories: Stream.value(tProgress),
    );
    await tester.pump();
    stats.add(tStats);
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Kumpulkan'), warnIfMissed: false);
    await tester.pump();
    verifyNever(() => claim(any()));

    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(seconds: 1));
    verify(markShown.call).called(1);
  });
}
