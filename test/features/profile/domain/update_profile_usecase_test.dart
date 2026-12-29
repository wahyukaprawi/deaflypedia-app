import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/profile_update.dart';
import 'package:deaflypedia_v2/features/profile/domain/repository/profile_repository.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late MockProfileRepository repository;
  late UpdateProfileUseCase useCase;

  setUpAll(
    () => registerFallbackValue(
      const ProfileUpdate(username: '', age: 0, hearingLevel: null),
    ),
  );

  setUp(() {
    repository = MockProfileRepository();
    useCase = UpdateProfileUseCase(repository);
  });

  test('nama di-trim sebelum disimpan', () async {
    when(() => repository.updateProfile(any()))
        .thenAnswer((_) async => const Success(null));

    await useCase(
      const ProfileUpdate(username: '  Budi  ', age: 20, hearingLevel: null),
    );

    verify(
      () => repository.updateProfile(
        const ProfileUpdate(username: 'Budi', age: 20, hearingLevel: null),
      ),
    ).called(1);
  });

  test('nama kosong atau umur 0 ditolak', () async {
    expect(
      await useCase(
        const ProfileUpdate(username: ' ', age: 20, hearingLevel: null),
      ),
      isA<Fail<void>>().having((r) => r.failure, 'f', isA<ValidationFailure>()),
    );
    expect(
      await useCase(
        const ProfileUpdate(username: 'Budi', age: 0, hearingLevel: null),
      ),
      isA<Fail<void>>(),
    );
    verifyNever(() => repository.updateProfile(any()));
  });
}
