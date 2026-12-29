import 'package:bloc_test/bloc_test.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/entities/alphabet_sign.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/bloc/alphabet_detail_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'alphabet_mocks.dart';

void main() {
  late MockGetAlphabetSign getSign;
  const sign = AlphabetSign(letter: 'A', videoUrl: 'a.mp4');

  setUp(() => getSign = MockGetAlphabetSign());

  blocTest<AlphabetDetailCubit, AlphabetDetailState>(
    'memuat isyarat',
    setUp: () =>
        when(() => getSign('A')).thenAnswer((_) async => const Success(sign)),
    build: () => AlphabetDetailCubit(getSign),
    act: (cubit) => cubit.load('A'),
    expect: () => [
      const AlphabetDetailState(),
      const AlphabetDetailState(status: AlphabetDetailStatus.ready, sign: sign),
    ],
  );

  blocTest<AlphabetDetailCubit, AlphabetDetailState>(
    'gagal memuat',
    setUp: () =>
        when(() => getSign('A'))
            .thenAnswer((_) async => const Fail(NetworkFailure())),
    build: () => AlphabetDetailCubit(getSign),
    act: (cubit) => cubit.load('A'),
    expect: () => [
      const AlphabetDetailState(),
      AlphabetDetailState(
        status: AlphabetDetailStatus.failure,
        errorMessage: const NetworkFailure().message,
      ),
    ],
  );
}
