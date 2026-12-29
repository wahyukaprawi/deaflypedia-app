import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/onboarding_data.dart';

abstract interface class AuthRepository {
  Stream<AuthStatus> watchAuthStatus();

  Future<Result<List<Avatar>>> getAvatars();

  Future<Result<void>> completeOnboarding(OnboardingData data);
}
