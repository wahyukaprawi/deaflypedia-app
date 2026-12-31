import 'dart:async';

import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/profile_update.dart';
import 'package:deaflypedia_v2/features/profile/presentation/bloc/avatar_picker/avatar_picker_cubit.dart';
import 'package:deaflypedia_v2/features/profile/presentation/bloc/profile/profile_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';
import 'profile_mocks.dart';

void main() {
  late MockGetProfile getProfile;
  late MockUpdateProfile updateProfile;
  late MockUpdateAvatar updateAvatar;
  late MockDeleteAccount deleteAccount;

  setUpAll(
    () => registerFallbackValue(
      const ProfileUpdate(username: '', age: 0, hearingLevel: null),
    ),
  );

  setUp(() {
    getProfile = MockGetProfile();
    updateProfile = MockUpdateProfile();
    updateAvatar = MockUpdateAvatar();
    deleteAccount = MockDeleteAccount();
    when(() => getProfile(const NoParams()))
        .thenAnswer((_) async => const Success(tProfile));
  });

  Future<ProfileCubit> loaded() async {
    final cubit = ProfileCubit(
      getProfile: getProfile,
      updateProfile: updateProfile,
      updateAvatar: updateAvatar,
      deleteAccount: deleteAccount,
    );
    await cubit.load();
    return cubit;
  }

  test('memuat profil ke form', () async {
    final cubit = await loaded();

    expect(cubit.state.status, ProfileStatus.ready);
    expect(cubit.state.username, 'Budi');
    expect(cubit.state.ageText, '20');
    expect(cubit.state.hearingLevel, HearingLevel.moderate);
    expect(cubit.state.canSave, isFalse);
  });

  test('gagal memuat', () async {
    when(() => getProfile(const NoParams()))
        .thenAnswer((_) async => const Fail(NetworkFailure()));
    final cubit = await loaded();

    expect(cubit.state.status, ProfileStatus.failure);
  });

  test('tombol edit aktif hanya jika berubah dan valid', () async {
    final cubit = await loaded()
      ..usernameChanged('Budi ');
    expect(cubit.state.canSave, isFalse);

    cubit.usernameChanged('Andi');
    expect(cubit.state.canSave, isTrue);

    cubit.ageChanged('');
    expect(cubit.state.canSave, isFalse);

    cubit
      ..ageChanged('20')
      ..usernameChanged('Budi')
      ..hearingLevelChanged(HearingLevel.profound);
    expect(cubit.state.canSave, isTrue);
  });

  test('simpan berhasil memperbarui data tersimpan', () async {
    when(() => updateProfile(any()))
        .thenAnswer((_) async => const Success(null));
    final cubit = await loaded()
      ..usernameChanged('  Andi ')
      ..ageChanged('21');

    await cubit.save();

    expect(cubit.state.saveStatus, ProfileActionStatus.success);
    expect(cubit.state.profile?.username, 'Andi');
    expect(cubit.state.profile?.age, 21);
    expect(cubit.state.username, 'Andi');
    expect(cubit.state.canSave, isFalse);
  });

  test('simpan gagal', () async {
    when(() => updateProfile(any()))
        .thenAnswer((_) async => const Fail(ServerFailure()));
    final cubit = await loaded()
      ..usernameChanged('Andi');

    await cubit.save();

    expect(cubit.state.saveStatus, ProfileActionStatus.failure);
    expect(cubit.state.canSave, isTrue);
  });

  test('ganti avatar langsung tampil, kembali jika gagal', () async {
    final completer = Completer<Result<void>>();
    when(() => updateAvatar('b.png')).thenAnswer((_) => completer.future);
    final cubit = await loaded();

    final pending = cubit.selectAvatar('b.png');
    expect(cubit.state.profile?.avatarUrl, 'b.png');

    completer.complete(const Fail(NetworkFailure()));
    await pending;
    expect(cubit.state.profile?.avatarUrl, tProfile.avatarUrl);
  });

  test('logout berhasil dan gagal', () async {
    when(() => deleteAccount(const NoParams()))
        .thenAnswer((_) async => const Fail(NetworkFailure()));
    final cubit = await loaded();

    await cubit.logout();
    expect(cubit.state.logoutStatus, ProfileActionStatus.failure);

    when(() => deleteAccount(const NoParams()))
        .thenAnswer((_) async => const Success(null));
    await cubit.logout();
    expect(cubit.state.logoutStatus, ProfileActionStatus.success);
  });

  test('pilih avatar bisa dibatalkan dengan tap ulang', () async {
    final getAvatars = MockGetAvatars();
    when(() => getAvatars(const NoParams())).thenAnswer(
      (_) async => const Success([
        Avatar(id: '1', url: 'a.png'),
        Avatar(id: '2', url: 'b.png'),
      ]),
    );
    final picker = AvatarPickerCubit(getAvatars);
    await picker.load();

    expect(picker.toggle(1)?.url, 'b.png');
    expect(picker.state.selectedIndex, 1);
    expect(picker.toggle(1), isNull);
    expect(picker.state.selectedIndex, isNull);
  });

  test(
    'avatar yang sedang dipakai langsung terpilih saat sheet dibuka',
    () async {
      final getAvatars = MockGetAvatars();
      when(() => getAvatars(const NoParams())).thenAnswer(
        (_) async => const Success([
          Avatar(id: '1', url: 'a.png'),
          Avatar(id: '2', url: 'b.png'),
        ]),
      );
      final picker = AvatarPickerCubit(getAvatars);

      await picker.load(currentUrl: 'b.png');
      expect(picker.state.selectedIndex, 1);

      await picker.load();
      expect(picker.state.selectedIndex, 1);
    },
  );
}
