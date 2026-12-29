import 'dart:async';

import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/core/widgets/df_loading.dart';
import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/complete_onboarding_usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/get_avatars_usecase.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/onboarding/onboarding_cubit.dart';
import 'package:deaflypedia_v2/features/auth/presentation/pages/onboarding_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

class _MockGetAvatars extends Mock implements GetAvatarsUseCase {}

class _MockComplete extends Mock implements CompleteOnboardingUseCase {}

void main() {
  late _MockGetAvatars getAvatars;
  late _MockComplete complete;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(tOnboardingData);
  });

  setUp(() {
    getAvatars = _MockGetAvatars();
    complete = _MockComplete();
    when(() => getAvatars(const NoParams()))
        .thenAnswer((_) async => const Success(<Avatar>[]));
    sl.registerFactory(
      () =>
          OnboardingCubit(getAvatars: getAvatars, completeOnboarding: complete),
    );
  });

  tearDown(sl.reset);

  Future<void> pumpApp(WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: TextButton(
              onPressed: () => context.push(AppRoutes.onboarding),
              child: const Text('INTRO'),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.onboarding,
          builder: (_, _) => const OnboardingPage(),
          routes: [
            GoRoute(
              path: 'finish',
              builder: (_, state) => Text('FINISH ${state.extra}'),
            ),
          ],
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );
    await tester.tap(find.text('INTRO'));
    await tester.pumpAndSettle();
  }

  Future<void> pumpFrames(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  OnboardingCubit cubitOf(WidgetTester tester) =>
      BlocProvider.of<OnboardingCubit>(
        tester.element(find.text('Siapa nama Anda?')),
      );

  testWidgets('pindah step dalam 1 halaman, back mundur step lalu keluar', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(find.text('Siapa nama Anda?'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Budi');
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text('Selanjutnya'));
    await tester.pumpAndSettle();
    expect(find.text('Berapa umur Anda saat ini?'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Siapa nama Anda?'), findsOneWidget);
    expect(find.text('Budi'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await tester.pumpAndSettle();
    expect(find.text('INTRO'), findsOneWidget);
  });

  testWidgets('avatar loading memakai shimmer', (tester) async {
    final avatars = Completer<Result<List<Avatar>>>();
    when(() => getAvatars(const NoParams())).thenAnswer((_) => avatars.future);
    await pumpApp(tester);
    final cubit = cubitOf(tester);
    cubit
      ..usernameChanged('Budi')
      ..nextStep()
      ..ageChanged('12')
      ..nextStep()
      ..hearingLevelChanged(HearingLevel.severe)
      ..nextStep();
    await pumpFrames(tester);

    expect(find.text('Pilih avatar untuk\nprofil Anda'), findsOneWidget);
    expect(find.byType(AppShimmer), findsOneWidget);

    avatars.complete(const Success([]));
    await pumpFrames(tester);
    expect(find.byType(AppShimmer), findsNothing);
  });

  testWidgets('Daftar: loading dialog lalu ke Finish dengan nama', (
    tester,
  ) async {
    final submit = Completer<Result<void>>();
    when(() => complete(any())).thenAnswer((_) => submit.future);

    await pumpApp(tester);
    final cubit = cubitOf(tester);
    cubit
      ..usernameChanged('Budi ')
      ..nextStep()
      ..ageChanged('12')
      ..nextStep()
      ..hearingLevelChanged(HearingLevel.severe)
      ..nextStep()
      ..avatarToggled(tAvatar);
    await pumpFrames(tester);

    await tester.tap(find.text('Daftar'));
    await tester.pump();
    expect(find.byType(DfLoading), findsOneWidget);

    submit.complete(const Success(null));
    await tester.pumpAndSettle();
    expect(find.byType(DfLoading), findsNothing);
    expect(find.text('FINISH Budi'), findsOneWidget);
  });

  testWidgets('Daftar gagal: dialog ditutup dan snackbar error tampil', (
    tester,
  ) async {
    when(() => complete(any()))
        .thenAnswer((_) async => const Fail(NetworkFailure('offline')));

    await pumpApp(tester);
    cubitOf(tester)
      ..usernameChanged('Budi')
      ..nextStep()
      ..ageChanged('12')
      ..nextStep()
      ..hearingLevelChanged(HearingLevel.severe)
      ..nextStep()
      ..avatarToggled(tAvatar);
    await pumpFrames(tester);

    await tester.tap(find.text('Daftar'));
    await tester.pumpAndSettle();

    expect(find.byType(DfLoading), findsNothing);
    expect(
      find.text('Terjadi kesalahan saat menyimpan data: offline'),
      findsOneWidget,
    );
    expect(find.text('Pilih avatar untuk\nprofil Anda'), findsOneWidget);
  });
}
