import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/onboarding_data.dart';
import 'package:deaflypedia_v2/features/auth/domain/repository/auth_repository.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/complete_onboarding_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepository repository;
  late CompleteOnboardingUseCase useCase;

  setUpAll(() => registerFallbackValue(tOnboardingData));

  setUp(() {
    repository = _MockAuthRepository();
    useCase = CompleteOnboardingUseCase(repository);
    when(() => repository.completeOnboarding(any()))
        .thenAnswer((_) async => const Success(null));
  });

  test('nama di-trim sebelum dikirim ke repository', () async {
    final result = await useCase(
      const OnboardingData(
        username: '  Budi  ',
        age: 12,
        hearingLevel: HearingLevel.severe,
        avatarUrl: 'https://img/a1.png',
      ),
    );

    expect(result, isA<Success<void>>());
    verify(() => repository.completeOnboarding(tOnboardingData)).called(1);
  });

  for (final (label, data) in [
    (
      'nama kosong',
      const OnboardingData(
        username: '   ',
        age: 12,
        hearingLevel: HearingLevel.mild,
        avatarUrl: 'x',
      ),
    ),
    (
      'umur 0',
      const OnboardingData(
        username: 'Budi',
        age: 0,
        hearingLevel: HearingLevel.mild,
        avatarUrl: 'x',
      ),
    ),
    (
      'avatar kosong',
      const OnboardingData(
        username: 'Budi',
        age: 12,
        hearingLevel: HearingLevel.mild,
        avatarUrl: '',
      ),
    ),
  ]) {
    test('$label → ValidationFailure tanpa memanggil repository', () async {
      final result = await useCase(data);

      expect((result as Fail).failure, isA<ValidationFailure>());
      verifyNever(() => repository.completeOnboarding(any()));
    });
  }
}
