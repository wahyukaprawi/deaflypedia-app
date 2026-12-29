import 'dart:async';

import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/profile_update.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/user_profile.dart';
import 'package:deaflypedia_v2/features/profile/presentation/bloc/avatar_picker/avatar_picker_cubit.dart';
import 'package:deaflypedia_v2/features/profile/presentation/bloc/profile/profile_cubit.dart';
import 'package:deaflypedia_v2/features/profile/presentation/pages/profile_page.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_skeleton.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/select_avatar_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'profile_mocks.dart';

void main() {
  late MockGetProfile getProfile;
  late MockUpdateProfile updateProfile;
  late MockUpdateAvatar updateAvatar;
  late MockDeleteAccount deleteAccount;
  late MockGetAvatars getAvatars;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(
      const ProfileUpdate(username: '', age: 0, hearingLevel: null),
    );
  });

  setUp(() {
    getProfile = MockGetProfile();
    updateProfile = MockUpdateProfile();
    updateAvatar = MockUpdateAvatar();
    deleteAccount = MockDeleteAccount();
    getAvatars = MockGetAvatars();
    sl.registerFactory(() => AvatarPickerCubit(getAvatars));
  });

  tearDown(() => sl.unregister<AvatarPickerCubit>());

  Future<void> pump(
    WidgetTester tester, {
    Future<Result<UserProfile>> Function()? profile,
  }) async {
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    when(() => getProfile(const NoParams())).thenAnswer(
      (_) => profile?.call() ?? Future.value(const Success(tProfile)),
    );
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => BlocProvider(
            create: (_) => ProfileCubit(
              getProfile: getProfile,
              updateProfile: updateProfile,
              updateAvatar: updateAvatar,
              deleteAccount: deleteAccount,
            )..load(),
            child: const ProfileView(isActive: true, version: '1.1.0'),
          ),
        ),
        GoRoute(path: '/intro', builder: (_, _) => const Text('INTRO')),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );
    await tester.pump();
  }

  testWidgets('skeleton selama memuat', (tester) async {
    final completer = Completer<Result<UserProfile>>();
    await pump(tester, profile: () => completer.future);

    expect(find.byType(ProfileSkeleton), findsOneWidget);
    completer.complete(const Success(tProfile));
    await tester.pump();
    expect(find.byType(ProfileSkeleton), findsNothing);
  });

  testWidgets('menampilkan data profil dan versi', (tester) async {
    await pump(tester);

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Budi'), findsOneWidget);
    expect(find.text('20'), findsOneWidget);
    expect(find.text('26-40 dB (Sedang)'), findsOneWidget);
    expect(find.text('Deaflypedia v1.1.0'), findsOneWidget);
  });

  testWidgets('edit profil menampilkan toast 3 detik', (tester) async {
    final onError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('overflowed')) return;
      onError?.call(details);
    };
    addTearDown(() => FlutterError.onError = onError);
    when(() => updateProfile(any()))
        .thenAnswer((_) async => const Success(null));
    await pump(tester);

    await tester.tap(find.text('Edit'));
    await tester.pump();
    verifyNever(() => updateProfile(any()));

    await tester.enterText(find.widgetWithText(TextFormField, 'Budi'), 'Andi');
    await tester.pump();
    await tester.tap(find.text('Edit'));
    await tester.pump();
    await tester.pump();

    expect(find.text('Profil berhasil diperbaharui!'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Profil berhasil diperbaharui!'), findsNothing);
  });

  testWidgets('umur hanya menerima angka', (tester) async {
    await pump(tester);

    await tester.enterText(find.widgetWithText(TextFormField, '20'), '2a-');
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('ganti avatar langsung tersimpan', (tester) async {
    when(() => getAvatars(const NoParams())).thenAnswer(
      (_) async => const Success([
        Avatar(id: '1', url: 'a.png'),
        Avatar(id: '2', url: 'b.png'),
      ]),
    );
    when(() => updateAvatar('b.png'))
        .thenAnswer((_) async => const Success(null));
    await pump(tester);

    await tester.tap(find.text('GANTI AVATAR'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(SelectAvatarSheet), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Avatar 2'));
    await tester.pump();
    verify(() => updateAvatar('b.png')).called(1);
  });

  testWidgets('logout menghapus akun lalu ke halaman intro', (tester) async {
    when(() => deleteAccount(const NoParams()))
        .thenAnswer((_) async => const Success(null));
    await pump(tester);

    await tester.tap(find.byTooltip('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Logout dari Deaflypedia'), findsOneWidget);

    await tester.tap(find.text('Logout aplikasi'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    verify(() => deleteAccount(const NoParams())).called(1);
    expect(find.text('INTRO'), findsOneWidget);
  });

  testWidgets('logout gagal menampilkan snackbar', (tester) async {
    when(() => deleteAccount(const NoParams()))
        .thenAnswer((_) async => const Fail(NetworkFailure()));
    await pump(tester);

    await tester.tap(find.byTooltip('Logout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Logout aplikasi'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    expect(
      find.text('Gagal logout: ${const NetworkFailure().message}'),
      findsOneWidget,
    );
    expect(find.text('Profile'), findsOneWidget);
  });
}
