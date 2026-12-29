import 'package:deaflypedia_v2/config/routes/app_router.dart';
import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const r = AppRouter.redirect;

  test('unknown → selalu di splash', () {
    expect(r(AuthStatus.unknown, AppRoutes.splash), isNull);
    expect(r(AuthStatus.unknown, AppRoutes.home), AppRoutes.splash);
  });

  test('authenticated → splash/intro ke home, onboarding tetap boleh', () {
    expect(r(AuthStatus.authenticated, AppRoutes.splash), AppRoutes.home);
    expect(r(AuthStatus.authenticated, AppRoutes.intro), AppRoutes.home);
    expect(r(AuthStatus.authenticated, AppRoutes.onboarding), isNull);
    expect(r(AuthStatus.authenticated, AppRoutes.onboardingFinish), isNull);
    expect(r(AuthStatus.authenticated, AppRoutes.home), isNull);
  });

  test('unauthenticated → halaman privat ke splash', () {
    expect(r(AuthStatus.unauthenticated, AppRoutes.home), AppRoutes.splash);
    expect(r(AuthStatus.unauthenticated, AppRoutes.intro), isNull);
    expect(r(AuthStatus.unauthenticated, AppRoutes.onboarding), isNull);
  });
}
