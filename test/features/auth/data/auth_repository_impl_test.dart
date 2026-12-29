import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:deaflypedia_v2/features/auth/data/data_sources/avatar_remote_data_source.dart';
import 'package:deaflypedia_v2/features/auth/data/data_sources/user_remote_data_source.dart';
import 'package:deaflypedia_v2/features/auth/data/models/avatar_model.dart';
import 'package:deaflypedia_v2/features/auth/data/models/user_model.dart';
import 'package:deaflypedia_v2/features/auth/data/repository/auth_repository_impl.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

class _MockAuthDs extends Mock implements AuthRemoteDataSource {}

class _MockUserDs extends Mock implements UserRemoteDataSource {}

class _MockAvatarDs extends Mock implements AvatarRemoteDataSource {}

void main() {
  late _MockAuthDs authDs;
  late _MockUserDs userDs;
  late _MockAvatarDs avatarDs;
  late AuthRepositoryImpl repository;

  setUpAll(
    () => registerFallbackValue(
      NewUserModel.fromOnboarding(tOnboardingData, DateTime(2026)),
    ),
  );

  setUp(() {
    authDs = _MockAuthDs();
    userDs = _MockUserDs();
    avatarDs = _MockAvatarDs();
    repository = AuthRepositoryImpl(
      authDataSource: authDs,
      userDataSource: userDs,
      avatarDataSource: avatarDs,
      now: () => DateTime(2026, 12, 29, 14, 30),
    );
  });

  test('watchAuthStatus memetakan uid ke AuthStatus', () {
    when(authDs.authStateChanges)
        .thenAnswer((_) => Stream.fromIterable([null, 'uid-1']));

    expect(
      repository.watchAuthStatus(),
      emitsInOrder([AuthStatus.unauthenticated, AuthStatus.authenticated]),
    );
  });

  test('getAvatars mengembalikan entity', () async {
    when(avatarDs.getAvatars).thenAnswer(
      (_) async => [
        const AvatarModel(id: 'a1', avatarUrl: 'https://img/a1.png'),
      ],
    );

    final result = await repository.getAvatars();

    expect((result as Success).data, [tAvatar]);
  });

  group('completeOnboarding', () {
    test('sukses: sign in lalu tulis user dengan data V1', () async {
      when(authDs.signInAnonymously).thenAnswer((_) async => 'uid-1');
      when(() => userDs.createUserWithProgress(any(), any()))
          .thenAnswer((_) async {});

      final result = await repository.completeOnboarding(tOnboardingData);

      expect(result, isA<Success<void>>());
      final captured =
          verify(() => userDs.createUserWithProgress('uid-1', captureAny()))
                  .captured
                  .single
              as NewUserModel;
      final json = captured.toFirestore();
      expect(json['username'], 'Budi');
      expect(json['age'], 12);
      expect(json['klasifikasi'], '56-70 dB');
      expect(json['avatar'], 'https://img/a1.png');
      expect(json['xp'], 0);
      expect(json['streak'], 1);
      expect(json['isyarat'], 0);
      expect(
        json['lastActivityDate'],
        Timestamp.fromDate(DateTime(2026, 12, 29)),
      );
      verifyNever(authDs.deleteCurrentUser);
    });

    test('gagal simpan profil → akun anonim dihapus (rollback)', () async {
      when(authDs.signInAnonymously).thenAnswer((_) async => 'uid-1');
      when(() => userDs.createUserWithProgress(any(), any())).thenThrow(
        FirebaseException(plugin: 'cloud_firestore', code: 'unavailable'),
      );
      when(authDs.deleteCurrentUser).thenAnswer((_) async {});

      final result = await repository.completeOnboarding(tOnboardingData);

      expect((result as Fail).failure, isA<NetworkFailure>());
      verify(authDs.deleteCurrentUser).called(1);
    });

    test('rollback gagal tetap mengembalikan failure awal', () async {
      when(authDs.signInAnonymously).thenAnswer((_) async => 'uid-1');
      when(() => userDs.createUserWithProgress(any(), any())).thenThrow(
        FirebaseException(plugin: 'cloud_firestore', code: 'permission-denied'),
      );
      when(authDs.deleteCurrentUser).thenThrow(Exception('offline'));

      final result = await repository.completeOnboarding(tOnboardingData);

      expect((result as Fail).failure, isA<ServerFailure>());
    });

    test('sign in gagal → tidak menulis apa pun', () async {
      when(authDs.signInAnonymously).thenThrow(Exception('x'));

      final result = await repository.completeOnboarding(tOnboardingData);

      expect(result, isA<Fail<void>>());
      verifyNever(() => userDs.createUserWithProgress(any(), any()));
      verifyNever(authDs.deleteCurrentUser);
    });
  });
}
