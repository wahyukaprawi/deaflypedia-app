import 'dart:async';

import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/bloc/leaderboard_cubit.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/pages/leaderboard_page.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_row.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_skeleton.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/podium_user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'leaderboard_cubit_test.dart' show MockWatchLeaderboard;

void main() {
  late MockWatchLeaderboard watch;

  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  setUp(() => watch = MockWatchLeaderboard());

  Future<void> pump(WidgetTester tester, Stream<Leaderboard> stream) async {
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    when(() => watch(const NoParams())).thenAnswer((_) => stream);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: BlocProvider(
          create: (_) => LeaderboardCubit(watch)..start(),
          child: const LeaderboardView(),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('skeleton selama memuat', (tester) async {
    await pump(tester, StreamController<Leaderboard>().stream);

    expect(find.text('Peringkat'), findsOneWidget);
    expect(find.byType(LeaderboardSkeleton), findsOneWidget);
  });

  testWidgets('podium berurutan 2-1-3 dan daftar mulai nomor 4', (
    tester,
  ) async {
    await pump(tester, Stream.value(Leaderboard.fromRanked(tEntries(5))));

    expect(find.byType(LeaderboardSkeleton), findsNothing);
    final podiumX = [
      for (final name in ['User 2', 'User 1', 'User 3'])
        tester.getCenter(find.text(name)).dx,
    ];
    expect(podiumX[0] < podiumX[1] && podiumX[1] < podiumX[2], isTrue);
    expect(find.byType(PodiumUser), findsNWidgets(3));
    expect(find.text('50 XP'), findsOneWidget);

    expect(find.byType(LeaderboardRow), findsNWidgets(2));
    expect(find.text('4.'), findsOneWidget);
    expect(find.text('5.'), findsOneWidget);
    expect(find.text('User 5'), findsOneWidget);
  });

  testWidgets('nama panjang tidak overflow', (tester) async {
    await pump(
      tester,
      Stream.value(
        Leaderboard.fromRanked([
          ...tEntries(3),
          tEntries(1).first
              .copyWithName('Nama Pengguna Yang Sangat Panjang Sekali'),
        ]),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('4.'), findsOneWidget);
  });

  testWidgets('kosong', (tester) async {
    await pump(tester, Stream.value(Leaderboard.fromRanked(const [])));
    expect(find.text('Tidak ditemukan pengguna'), findsOneWidget);
  });

  testWidgets('error', (tester) async {
    await pump(tester, Stream.error('denied'));
    expect(find.text('Kesalahan memuat halaman peringkat'), findsOneWidget);
  });
}
