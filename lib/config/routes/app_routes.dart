abstract final class AppRoutes {
  static const String splash = '/';
  static const String intro = '/intro';

  static const String onboarding = '/onboarding';
  static const String onboardingFinish = '/onboarding/finish';

  static const String home = '/home';
  static const String alphabet = '/alphabet';
  static const String leaderboard = '/leaderboard';
  static const String profile = '/profile';
  static const String lessonList = '/lessons';
  static const String lesson = '/lesson';
  static const String lessonResult = '/lesson/result';

  static const Set<String> public = {
    splash,
    intro,
    onboarding,
    onboardingFinish,
  };
}
