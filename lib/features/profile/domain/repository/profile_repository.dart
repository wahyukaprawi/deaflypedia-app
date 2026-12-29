import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/profile_update.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/user_profile.dart';

abstract interface class ProfileRepository {
  Future<Result<UserProfile>> getProfile();

  Future<Result<void>> updateProfile(ProfileUpdate update);

  Future<Result<void>> updateAvatar(String avatarUrl);

  Future<Result<void>> deleteAccount();
}
