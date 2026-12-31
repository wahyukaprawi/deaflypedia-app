import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:deaflypedia_v2/core/error/guard.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/storage/prefs_service.dart';
import 'package:deaflypedia_v2/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:deaflypedia_v2/features/profile/data/models/user_profile_model.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/profile_update.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/user_profile.dart';
import 'package:deaflypedia_v2/features/profile/domain/repository/profile_repository.dart';
import 'package:flutter/foundation.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl({required this._remote, required this._prefs});

  final ProfileRemoteDataSource _remote;
  final PrefsService _prefs;

  @override
  Future<Result<UserProfile>> getProfile() => guard(() async {
    final data = await _remote.getUser(_remote.currentUid);
    if (data == null) {
      throw const NotFoundException('Data profil tidak ditemukan.');
    }
    return UserProfileModel.fromMap(data);
  });

  @override
  Future<Result<void>> updateProfile(ProfileUpdate update) => guard(
    () => _remote.updateUser(
      _remote.currentUid,
      UserProfileModel.toUpdate(update),
    ),
  );

  @override
  Future<Result<void>> updateAvatar(String avatarUrl) => guard(
    () => _remote.updateUser(_remote.currentUid, {'avatar': avatarUrl}),
  );

  @override
  Future<Result<void>> deleteAccount() => guard(() async {
    final uid = _remote.currentUid;
    await _remote.ensureOnline(uid);
    try {
      await _remote.deleteProgress(uid);
    } catch (error) {
      debugPrint('Hapus progress dilewati: $error');
    }
    await _remote.deleteUser(uid);
    await _remote.deleteAuthUser();
    await _prefs.clearUser(uid);
  });
}
