import 'package:bloc_test/bloc_test.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';
import 'package:deaflypedia_v2/features/home/presentation/bloc/beranda_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'beranda_mocks.dart';

void main() {
  late MockWatchUserStats watchStats;
  late MockWatchCategoryProgress watchCategories;
  late MockClaimDailyBonus claim;
  late MockIsCoachMarkShown isShown;
  late MockMarkCoachMarkShown markShown;
  final now = DateTime(2026, 12, 29, 10);

  setUpAll(() => registerFallbackValue(DateTime(2026)));

  setUp(() {
    watchStats = MockWatchUserStats();
    watchCategories = MockWatchCategoryProgress();
    claim = MockClaimDailyBonus();
    isShown = MockIsCoachMarkShown();
    markShown = MockMarkCoachMarkShown();
  });

  BerandaCubit build() => BerandaCubit(
    watchUserStats: watchStats,
    watchCategoryProgress: watchCategories,
    claimDailyBonus: claim,
    isCoachMarkShown: isShown,
    markCoachMarkShown: markShown,
    now: () => now,
  );

  blocTest<BerandaCubit, BerandaState>(
    'start: stats + kategori → ready, bonus bisa diklaim',
    setUp: () {
      when(() => watchStats(const NoParams()))
          .thenAnswer((_) => Stream.value(tStats));
      when(() => watchCategories(const NoParams()))
          .thenAnswer((_) => Stream.value(tProgress));
    },
    build: build,
    act: (cubit) => cubit.start(),
    verify: (cubit) {
      expect(cubit.state.status, BerandaStatus.ready);
      expect(cubit.state.canClaimBonus, isTrue);
      expect(cubit.state.categories, tProgress);
    },
  );

  blocTest<BerandaCubit, BerandaState>(
    'sudah klaim hari ini → canClaimBonus false',
    setUp: () {
      when(() => watchStats(const NoParams())).thenAnswer(
        (_) => Stream.value(
          UserStats(
            username: 'a',
            xp: 0,
            streak: 0,
            isyarat: 0,
            lastClaim: DateTime(2026, 12, 29, 8),
          ),
        ),
      );
      when(() => watchCategories(const NoParams()))
          .thenAnswer((_) => const Stream.empty());
    },
    build: build,
    act: (cubit) => cubit.start(),
    verify: (cubit) => expect(cubit.state.canClaimBonus, isFalse),
  );

  blocTest<BerandaCubit, BerandaState>(
    'error stream tanpa data → failure',
    setUp: () {
      when(() => watchStats(const NoParams()))
          .thenAnswer((_) => Stream.error(Exception('x')));
      when(() => watchCategories(const NoParams()))
          .thenAnswer((_) => const Stream.empty());
    },
    build: build,
    act: (cubit) => cubit.start(),
    verify: (cubit) => expect(cubit.state.status, BerandaStatus.failure),
  );

  blocTest<BerandaCubit, BerandaState>(
    'klaim sukses → claimed dan tombol nonaktif',
    setUp: () =>
        when(() => claim(now)).thenAnswer((_) async => const Success(true)),
    build: build,
    seed: () => const BerandaState(stats: tStats, canClaimBonus: true),
    act: (cubit) => cubit.claimDailyBonus(),
    expect: () => const [
      BerandaState(
        stats: tStats,
        canClaimBonus: true,
        claimStatus: ClaimStatus.claiming,
      ),
      BerandaState(stats: tStats, claimStatus: ClaimStatus.claimed),
    ],
  );

  blocTest<BerandaCubit, BerandaState>(
    'klaim ditolak transaksi (sudah diklaim) → idle tanpa toast',
    setUp: () =>
        when(() => claim(now)).thenAnswer((_) async => const Success(false)),
    build: build,
    seed: () => const BerandaState(stats: tStats, canClaimBonus: true),
    act: (cubit) => cubit.claimDailyBonus(),
    expect: () => const [
      BerandaState(
        stats: tStats,
        canClaimBonus: true,
        claimStatus: ClaimStatus.claiming,
      ),
      BerandaState(stats: tStats),
    ],
  );

  blocTest<BerandaCubit, BerandaState>(
    'klaim gagal → tombol tetap aktif',
    setUp: () =>
        when(() => claim(now))
            .thenAnswer((_) async => const Fail(NetworkFailure())),
    build: build,
    seed: () => const BerandaState(stats: tStats, canClaimBonus: true),
    act: (cubit) => cubit.claimDailyBonus(),
    expect: () => const [
      BerandaState(
        stats: tStats,
        canClaimBonus: true,
        claimStatus: ClaimStatus.claiming,
      ),
      BerandaState(stats: tStats, canClaimBonus: true),
    ],
  );

  blocTest<BerandaCubit, BerandaState>(
    'tidak bisa klaim → tidak memanggil use case',
    build: build,
    seed: () => const BerandaState(stats: tStats),
    act: (cubit) => cubit.claimDailyBonus(),
    expect: () => const <BerandaState>[],
    verify: (_) => verifyNever(() => claim(any())),
  );

  test('shouldShowCoachMark mengikuti preferensi, aman jika error', () {
    when(isShown.call).thenReturn(false);
    expect(build().shouldShowCoachMark, isTrue);

    when(isShown.call).thenThrow(Exception('no user'));
    expect(build().shouldShowCoachMark, isFalse);
  });
}
