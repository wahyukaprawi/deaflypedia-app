import 'dart:async';

import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/entities/alphabet_sign.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/bloc/alphabet_detail_cubit.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/pages/alphabet_page.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/widgets/alphabet_detail_sheet.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/widgets/letter_tile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import 'alphabet_mocks.dart';

void main() {
  late MockGetAlphabetSign getSign;

  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  setUp(() {
    getSign = MockGetAlphabetSign();
    sl.registerFactory(() => AlphabetDetailCubit(getSign));
  });

  tearDown(() => sl.unregister<AlphabetDetailCubit>());

  Future<void> pump(WidgetTester tester) async {
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const AlphabetPage()),
    );
  }

  testWidgets('menampilkan 26 huruf dengan Z di baris sendiri', (tester) async {
    await pump(tester);

    expect(find.byType(LetterTile), findsNWidgets(26));
    final y = tester.getCenter(find.text('Y')).dy;
    final z = tester.getCenter(find.text('Z'));
    expect(z.dy, greaterThan(y));
    expect(z.dx, closeTo(tester.view.physicalSize.width / 3 / 2, 1));
  });

  testWidgets('tap huruf langsung membuka sheet dengan shimmer', (
    tester,
  ) async {
    final completer = Completer<Result<AlphabetSign>>();
    when(() => getSign('B')).thenAnswer((_) => completer.future);
    await pump(tester);

    await tester.tap(find.text('B'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(AlphabetDetailSheet), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AlphabetDetailSheet),
        matching: find.byType(AppShimmer),
      ),
      findsOneWidget,
    );

    await tester.tap(find.bySemanticsLabel('Tutup'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(AlphabetDetailSheet), findsNothing);
    completer.complete(const Fail(NetworkFailure()));
  });

  testWidgets('tap ganda hanya membuka satu sheet', (tester) async {
    when(() => getSign(any()))
        .thenAnswer((_) => Completer<Result<AlphabetSign>>().future);
    await pump(tester);

    await tester.tap(find.text('C'));
    await tester.tap(find.text('C'), warnIfMissed: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(AlphabetDetailSheet), findsOneWidget);
    verify(() => getSign('C')).called(1);
  });

  testWidgets('gagal memuat menampilkan pesan dan bisa dicoba lagi', (
    tester,
  ) async {
    when(() => getSign('D')).thenAnswer(
      (_) async => const Fail(NotFoundFailure('Isyarat huruf tidak ditemukan')),
    );
    await pump(tester);

    await tester.tap(find.text('D'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Isyarat huruf tidak ditemukan'), findsOneWidget);

    await tester.tap(find.text('Coba lagi'));
    await tester.pump();
    verify(() => getSign('D')).called(2);
  });
}
