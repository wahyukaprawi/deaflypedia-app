import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/alphabet/data/data_sources/alphabet_remote_data_source.dart';
import 'package:deaflypedia_v2/features/alphabet/data/repository/alphabet_repository_impl.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/entities/alphabet_sign.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAlphabetRemote extends Mock implements AlphabetRemoteDataSource {}

void main() {
  late MockAlphabetRemote remote;
  late AlphabetRepositoryImpl repository;
  const sign = AlphabetSign(letter: 'A', videoUrl: 'a.mp4');

  setUp(() {
    remote = MockAlphabetRemote();
    repository = AlphabetRepositoryImpl(remote);
  });

  test('huruf A sampai Z', () {
    expect(AlphabetSign.letters, hasLength(26));
    expect(AlphabetSign.letters.first, 'A');
    expect(AlphabetSign.letters.last, 'Z');
  });

  test('hasil berhasil disimpan di cache', () async {
    when(() => remote.getSign('A')).thenAnswer((_) async => sign);

    await repository.getSign('A');
    final second = await repository.getSign('A');

    expect(second, isA<Success<AlphabetSign>>());
    verify(() => remote.getSign('A')).called(1);
  });

  test('gagal tidak disimpan sehingga bisa dicoba lagi', () async {
    when(() => remote.getSign('B'))
        .thenThrow(const NotFoundException('Isyarat huruf tidak ditemukan'));

    final first = await repository.getSign('B');
    expect(
      first,
      isA<Fail<AlphabetSign>>().having(
        (r) => r.failure,
        'failure',
        const NotFoundFailure('Isyarat huruf tidak ditemukan'),
      ),
    );

    when(() => remote.getSign('B')).thenAnswer(
      (_) async => const AlphabetSign(letter: 'B', videoUrl: 'b.mp4'),
    );
    expect(await repository.getSign('B'), isA<Success<AlphabetSign>>());
  });
}
