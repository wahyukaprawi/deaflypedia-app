import 'dart:async';

import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/storage/prefs_service.dart';
import 'package:deaflypedia_v2/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:deaflypedia_v2/features/profile/data/repository/profile_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockProfileRemote extends Mock implements ProfileRemoteDataSource {}

class MockPrefs extends Mock implements PrefsService {}

void main() {
  late MockProfileRemote remote;
  late MockPrefs prefs;
  late ProfileRepositoryImpl repository;

  setUp(() {
    remote = MockProfileRemote();
    prefs = MockPrefs();
    repository = ProfileRepositoryImpl(remote: remote, prefs: prefs);
    when(() => remote.currentUid).thenReturn('u1');
    when(() => remote.ensureOnline('u1')).thenAnswer((_) async {});
    when(() => remote.deleteProgress('u1')).thenAnswer((_) async {});
    when(() => remote.deleteUser('u1')).thenAnswer((_) async {});
    when(remote.deleteAuthUser).thenAnswer((_) async {});
    when(() => prefs.clearUser('u1')).thenAnswer((_) async {});
  });

  test(
    'hapus akun berurutan: cek online, progress, user, auth, lokal',
    () async {
      final result = await repository.deleteAccount();

      expect(result, isA<Success<void>>());
      verifyInOrder([
        () => remote.ensureOnline('u1'),
        () => remote.deleteProgress('u1'),
        () => remote.deleteUser('u1'),
        remote.deleteAuthUser,
        () => prefs.clearUser('u1'),
      ]);
    },
  );

  test('gagal hapus progress tetap lanjut', () async {
    when(() => remote.deleteProgress('u1')).thenThrow(Exception('denied'));

    final result = await repository.deleteAccount();

    expect(result, isA<Success<void>>());
    verify(() => remote.deleteUser('u1')).called(1);
    verify(remote.deleteAuthUser).called(1);
  });

  test('gagal hapus dokumen user menghentikan proses', () async {
    when(() => remote.deleteUser('u1')).thenThrow(Exception('offline'));

    final result = await repository.deleteAccount();

    expect(result, isA<Fail<void>>());
    verifyNever(remote.deleteAuthUser);
    verifyNever(() => prefs.clearUser(any()));
  });

  test(
    'offline tidak menghapus apa pun dan gagal sebagai NetworkFailure',
    () async {
      when(() => remote.ensureOnline('u1')).thenThrow(TimeoutException('x'));

      final result = await repository.deleteAccount();

      expect(
        result,
        isA<Fail<void>>().having(
          (f) => f.failure,
          'failure',
          isA<NetworkFailure>(),
        ),
      );
      verifyNever(() => remote.deleteProgress(any()));
      verifyNever(() => remote.deleteUser(any()));
      verifyNever(remote.deleteAuthUser);
    },
  );

  test(
    'dokumen user tidak ada → NotFoundFailure, bukan profil guest',
    () async {
      when(() => remote.getUser('u1')).thenAnswer((_) async => null);

      expect(
        await repository.getProfile(),
        isA<Fail<Object>>().having(
          (f) => f.failure,
          'failure',
          isA<NotFoundFailure>(),
        ),
      );
    },
  );

  test('ganti avatar hanya mengubah field avatar', () async {
    when(() => remote.updateUser('u1', {'avatar': 'x.png'}))
        .thenAnswer((_) async {});

    expect(await repository.updateAvatar('x.png'), isA<Success<void>>());
  });
}
