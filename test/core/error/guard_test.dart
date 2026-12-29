import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/guard.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('guard', () {
    test('mengembalikan Success saat action berhasil', () async {
      final result = await guard(() async => 42);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).data, 42);
    });

    test('memetakan AuthException ke AuthFailure', () async {
      final result = await guard<int>(
        () async => throw const AuthException('Gagal membuat akun.'),
      );

      expect(
        (result as Fail<int>).failure,
        const AuthFailure('Gagal membuat akun.'),
      );
    });

    test('memetakan FirebaseAuthException network ke NetworkFailure', () async {
      final result = await guard<int>(
        () async => throw FirebaseAuthException(code: 'network-request-failed'),
      );

      expect((result as Fail<int>).failure, isA<NetworkFailure>());
    });

    test('memetakan FirebaseException unavailable ke NetworkFailure', () async {
      final result = await guard<int>(
        () async => throw FirebaseException(
          plugin: 'cloud_firestore',
          code: 'unavailable',
        ),
      );

      expect((result as Fail<int>).failure, isA<NetworkFailure>());
    });

    test('error lain menjadi UnknownFailure', () async {
      final result = await guard<int>(() async => throw StateError('x'));

      expect((result as Fail<int>).failure, isA<UnknownFailure>());
    });
  });

  test('Result.when memanggil cabang yang sesuai', () {
    const Result<int> ok = Success(1);
    const Result<int> ko = Fail(ServerFailure());

    expect(ok.when(success: (d) => 'ok $d', failure: (_) => 'ko'), 'ok 1');
    expect(
      ko.when(success: (_) => 'ok', failure: (f) => f.message),
      const ServerFailure().message,
    );
  });
}
