import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/config/routes/go_router_refresh_stream.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:deaflypedia_v2/features/auth/presentation/pages/introduction_page.dart';
import 'package:deaflypedia_v2/features/auth/presentation/pages/onboarding_finish_page.dart';
import 'package:deaflypedia_v2/features/auth/presentation/pages/onboarding_page.dart';
import 'package:deaflypedia_v2/features/auth/presentation/pages/splash_page.dart';
import 'package:deaflypedia_v2/features/home/presentation/pages/home_shell_page.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/models/lesson_args.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/pages/lesson_list_page.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/pages/lesson_page.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/pages/lesson_result_page.dart';
import 'package:go_router/go_router.dart';

abstract final class AppRouter {
  static GoRouter create(AuthBloc authBloc) {
    return GoRouter(
      initialLocation: AppRoutes.splash,
      refreshListenable: GoRouterRefreshStream(authBloc.stream),
      redirect: (context, state) =>
          redirect(authBloc.state.status, state.matchedLocation),
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) => const SplashPage(),
        ),
        GoRoute(
          path: AppRoutes.intro,
          builder: (context, state) => const IntroductionPage(),
        ),
        GoRoute(
          path: AppRoutes.onboarding,
          builder: (context, state) => const OnboardingPage(),
          routes: [
            GoRoute(
              path: 'finish',
              redirect: (context, state) =>
                  state.extra is String ? null : AppRoutes.home,
              builder: (context, state) =>
                  OnboardingFinishPage(username: state.extra! as String),
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const HomeShellPage(),
        ),
        GoRoute(
          path: AppRoutes.lessonList,
          redirect: (context, state) =>
              state.extra is String ? null : AppRoutes.home,
          builder: (context, state) =>
              LessonListPage(categoryId: state.extra! as String),
        ),
        GoRoute(
          path: AppRoutes.lesson,
          redirect: (context, state) =>
              state.extra is LessonArgs ? null : AppRoutes.home,
          builder: (context, state) =>
              LessonPage(args: state.extra! as LessonArgs),
        ),
        GoRoute(
          path: AppRoutes.lessonResult,
          redirect: (context, state) =>
              state.extra is LessonResultArgs ? null : AppRoutes.home,
          builder: (context, state) =>
              LessonResultPage(args: state.extra! as LessonResultArgs),
        ),
      ],
    );
  }

  static String? redirect(AuthStatus status, String location) {
    switch (status) {
      case AuthStatus.unknown:
        return location == AppRoutes.splash ? null : AppRoutes.splash;
      case AuthStatus.authenticated:
        return location == AppRoutes.splash || location == AppRoutes.intro
            ? AppRoutes.home
            : null;
      case AuthStatus.unauthenticated:
        return AppRoutes.public.contains(location) ? null : AppRoutes.splash;
    }
  }
}
