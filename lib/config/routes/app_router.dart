import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/features/auth/presentation/pages/splash_page.dart';
import 'package:go_router/go_router.dart';

/// Rute aplikasi. Redirect berdasarkan status login (AuthBloc)
/// ditambahkan saat fitur Auth dibuat.
abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
    ],
  );
}
