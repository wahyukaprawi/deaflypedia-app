import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/home/data/data_sources/home_local_data_source.dart';
import 'package:deaflypedia_v2/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:deaflypedia_v2/features/home/data/models/category_model.dart';
import 'package:deaflypedia_v2/features/home/data/models/user_stats_model.dart';
import 'package:deaflypedia_v2/features/home/data/repository/home_repository_impl.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements HomeRemoteDataSource {}

class _MockLocal extends Mock implements HomeLocalDataSource {}

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late HomeRepositoryImpl repository;

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    repository = HomeRepositoryImpl(remote: remote, local: local);
  });

  test('watchUserStats memetakan model ke entity', () {
    when(remote.watchUserStats).thenAnswer(
      (_) => Stream.value(
        UserStatsModel.fromFirestore(const {'username': 'Budi', 'xp': 5}),
      ),
    );

    expect(
      repository.watchUserStats(),
      emits(const UserStats(username: 'Budi', xp: 5, streak: 0, isyarat: 0)),
    );
  });

  test('watchCategoryProgress menggabungkan kategori + progress', () async {
    when(remote.getCategories).thenAnswer(
      (_) async => const [
        CategoryModel(id: 'a', iconLockUrl: 'l', iconUnlockUrl: 'u'),
        CategoryModel(id: 'b', iconLockUrl: 'l', iconUnlockUrl: 'u'),
      ],
    );
    when(() => remote.watchLessonCompletion(['a', 'b'])).thenAnswer(
      (_) => Stream.value({
        'a': [true, false],
        'b': [false],
      }),
    );

    final result = await repository.watchCategoryProgress().first;

    expect(result.map((r) => r.category.id), ['a', 'b']);
    expect(result.map((r) => r.isLocked), [false, true]);
    expect(result.first.completed, 1);
  });

  group('claimDailyBonus', () {
    final now = DateTime(2026, 12, 29, 10);

    test('mengirim 15 XP dan aturan reset jam 07.00', () async {
      bool Function(DateTime?)? captured;
      when(
        () => remote.claimDailyBonus(
          now: now,
          xp: 15,
          canClaim: any(named: 'canClaim'),
        ),
      ).thenAnswer((invocation) async {
        captured =
            invocation.namedArguments[#canClaim] as bool Function(DateTime?);
        return true;
      });

      final result = await repository.claimDailyBonus(now);

      expect((result as Success<bool>).data, isTrue);
      expect(captured!(null), isTrue);
      expect(captured!(DateTime(2026, 12, 29, 8)), isFalse);
    });

    test('error Firebase dipetakan ke Failure', () async {
      when(
        () => remote.claimDailyBonus(
          now: now,
          xp: 15,
          canClaim: any(named: 'canClaim'),
        ),
      ).thenThrow(FirebaseAuthException(code: 'network-request-failed'));

      final result = await repository.claimDailyBonus(now);

      expect((result as Fail).failure, isA<NetworkFailure>());
    });
  });

  test('coach mark memakai uid user saat ini', () async {
    when(() => remote.currentUid).thenReturn('uid-1');
    when(() => local.isCoachMarkShown('uid-1')).thenReturn(true);
    when(() => local.markCoachMarkShown('uid-1')).thenAnswer((_) async {});

    expect(repository.isCoachMarkShown(), isTrue);
    await repository.markCoachMarkShown();
    verify(() => local.markCoachMarkShown('uid-1')).called(1);
  });
}
