import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/onboarding_data.dart';
import 'package:deaflypedia_v2/features/auth/domain/repository/auth_repository.dart';

class CompleteOnboardingUseCase implements UseCase<void, OnboardingData> {
  const CompleteOnboardingUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Result<void>> call(OnboardingData params) {
    final username = params.username.trim();

    if (username.isEmpty) {
      return Future.value(const Fail(ValidationFailure('Nama wajib diisi.')));
    }
    if (params.age <= 0) {
      return Future.value(const Fail(ValidationFailure('Umur tidak valid.')));
    }
    if (params.avatarUrl.isEmpty) {
      return Future.value(const Fail(ValidationFailure('Pilih avatar.')));
    }

    return _repository.completeOnboarding(
      OnboardingData(
        username: username,
        age: params.age,
        hearingLevel: params.hearingLevel,
        avatarUrl: params.avatarUrl,
      ),
    );
  }
}
