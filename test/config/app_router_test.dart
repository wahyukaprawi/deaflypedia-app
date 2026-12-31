import 'dart:async';

import 'package:deaflypedia_v2/config/routes/app_router.dart';
import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const r = AppRouter.redirect;

  test('unknown → selalu di splash', () {
    expect(r(AuthStatus.unknown, AppRoutes.splash), isNull);
    expect(r(AuthStatus.unknown, AppRoutes.home), AppRoutes.splash);
  });

  test('authenticated → splash ke home, intro dan onboarding tetap boleh', () {
    expect(r(AuthStatus.authenticated, AppRoutes.splash), AppRoutes.home);
    expect(r(AuthStatus.authenticated, AppRoutes.intro), isNull);
    expect(r(AuthStatus.authenticated, AppRoutes.onboarding), isNull);
    expect(r(AuthStatus.authenticated, AppRoutes.onboardingFinish), isNull);
    expect(r(AuthStatus.authenticated, AppRoutes.home), isNull);
  });

  test('unauthenticated → halaman privat ke splash', () {
    expect(r(AuthStatus.unauthenticated, AppRoutes.home), AppRoutes.splash);
    expect(r(AuthStatus.unauthenticated, AppRoutes.intro), isNull);
    expect(r(AuthStatus.unauthenticated, AppRoutes.onboarding), isNull);
  });

  testWidgets('daftar dari intro tidak terlempar ke home saat login', (
    tester,
  ) async {
    final status = ValueNotifier(AuthStatus.unauthenticated);
    addTearDown(status.dispose);
    GoRoute page(String path) => GoRoute(
      path: path,
      builder: (_, _) => Text(path, textDirection: TextDirection.ltr),
    );
    final router = GoRouter(
      initialLocation: AppRoutes.intro,
      refreshListenable: status,
      redirect: (_, state) => r(status.value, state.matchedLocation),
      routes: [
        page(AppRoutes.splash),
        page(AppRoutes.intro),
        page(AppRoutes.onboarding),
        page(AppRoutes.onboardingFinish),
        page(AppRoutes.home),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));

    unawaited(router.push(AppRoutes.onboarding));
    await tester.pumpAndSettle();
    status.value = AuthStatus.authenticated;
    await tester.pumpAndSettle();
    expect(find.text(AppRoutes.onboarding), findsOneWidget);

    router.go(AppRoutes.onboardingFinish);
    await tester.pumpAndSettle();
    expect(find.text(AppRoutes.onboardingFinish), findsOneWidget);
  });
}
