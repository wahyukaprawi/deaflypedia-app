import 'package:bloc_test/bloc_test.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/complete_onboarding_usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/get_avatars_usecase.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/onboarding/onboarding_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

class _MockGetAvatars extends Mock implements GetAvatarsUseCase {}

class _MockComplete extends Mock implements CompleteOnboardingUseCase {}

void main() {
  late _MockGetAvatars getAvatars;
  late _MockComplete complete;

  setUpAll(() => registerFallbackValue(tOnboardingData));

  setUp(() {
    getAvatars = _MockGetAvatars();
    complete = _MockComplete();
  });

  OnboardingCubit build() =>
      OnboardingCubit(getAvatars: getAvatars, completeOnboarding: complete);

  const filled = OnboardingState(
    step: OnboardingStep.avatar,
    username: 'Budi',
    ageText: '12',
    hearingLevel: HearingLevel.severe,
    avatars: [tAvatar, tAvatar2],
    avatarsStatus: LoadStatus.success,
    selectedAvatar: tAvatar,
  );

  group('validasi tombol', () {
    test('nama kosong / spasi → tidak bisa lanjut', () {
      expect(const OnboardingState().canContinue, isFalse);
      expect(const OnboardingState(username: '   ').canContinue, isFalse);
      expect(const OnboardingState(username: 'Budi').canContinue, isTrue);
    });

    test('umur harus angka > 0', () {
      const step = OnboardingStep.age;
      expect(
        const OnboardingState(step: step, ageText: '').canContinue,
        isFalse,
      );
      expect(
        const OnboardingState(step: step, ageText: '0').canContinue,
        isFalse,
      );
      expect(
        const OnboardingState(step: step, ageText: '12').canContinue,
        isTrue,
      );
    });

    test('progress 0.25 → 1 sesuai step', () {
      expect(
        OnboardingStep.values
            .map((s) => OnboardingState(step: s).progress)
            .toList(),
        [0.25, 0.5, 0.75, 1.0],
      );
    });
  });

  blocTest<OnboardingCubit, OnboardingState>(
    'nextStep tidak jalan jika input belum valid',
    build: build,
    act: (cubit) => cubit.nextStep(),
    expect: () => const <OnboardingState>[],
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'isi nama → nextStep → step umur; previousStep kembali ke nama',
    build: build,
    act: (cubit) {
      cubit
        ..usernameChanged('Budi')
        ..nextStep()
        ..previousStep();
    },
    expect: () => const [
      OnboardingState(username: 'Budi'),
      OnboardingState(username: 'Budi', step: OnboardingStep.age),
      OnboardingState(username: 'Budi'),
    ],
  );

  test('previousStep di step pertama mengembalikan false', () {
    expect(build().previousStep(), isFalse);
  });

  blocTest<OnboardingCubit, OnboardingState>(
    'tap avatar yang sama membatalkan pilihan',
    build: build,
    act: (cubit) => cubit
      ..avatarToggled(tAvatar)
      ..avatarToggled(tAvatar),
    expect: () => const [
      OnboardingState(selectedAvatar: tAvatar),
      OnboardingState(),
    ],
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'loadAvatars: loading → success',
    setUp: () =>
        when(() => getAvatars(const NoParams()))
            .thenAnswer((_) async => const Success([tAvatar])),
    build: build,
    act: (cubit) => cubit.loadAvatars(),
    expect: () => const [
      OnboardingState(avatarsStatus: LoadStatus.loading),
      OnboardingState(avatarsStatus: LoadStatus.success, avatars: [tAvatar]),
    ],
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'loadAvatars: gagal → failure (grid kosong seperti V1)',
    setUp: () =>
        when(() => getAvatars(const NoParams()))
            .thenAnswer((_) async => const Fail(NetworkFailure())),
    build: build,
    act: (cubit) => cubit.loadAvatars(),
    expect: () => const [
      OnboardingState(avatarsStatus: LoadStatus.loading),
      OnboardingState(avatarsStatus: LoadStatus.failure),
    ],
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'submit sukses mengirim data onboarding',
    setUp: () =>
        when(() => complete(any()))
            .thenAnswer((_) async => const Success(null)),
    build: build,
    seed: () => filled,
    act: (cubit) => cubit.submit(),
    expect: () => [
      filled.copyWith(submitStatus: SubmitStatus.submitting),
      filled.copyWith(submitStatus: SubmitStatus.success),
    ],
    verify: (_) => verify(() => complete(tOnboardingData)).called(1),
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'submit gagal menyimpan pesan error',
    setUp: () =>
        when(() => complete(any()))
            .thenAnswer((_) async => const Fail(NetworkFailure('offline'))),
    build: build,
    seed: () => filled,
    act: (cubit) => cubit.submit(),
    expect: () => [
      filled.copyWith(submitStatus: SubmitStatus.submitting),
      filled.copyWith(
        submitStatus: SubmitStatus.failure,
        errorMessage: () => 'offline',
      ),
    ],
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'submit diabaikan jika avatar belum dipilih',
    build: build,
    seed: () => filled.copyWith(selectedAvatar: () => null),
    act: (cubit) => cubit.submit(),
    expect: () => const <OnboardingState>[],
  );
}
