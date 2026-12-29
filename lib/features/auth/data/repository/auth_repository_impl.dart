import 'package:deaflypedia_v2/core/error/guard.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:deaflypedia_v2/features/auth/data/data_sources/avatar_remote_data_source.dart';
import 'package:deaflypedia_v2/features/auth/data/data_sources/user_remote_data_source.dart';
import 'package:deaflypedia_v2/features/auth/data/models/user_model.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/onboarding_data.dart';
import 'package:deaflypedia_v2/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter/foundation.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource authDataSource,
    required UserRemoteDataSource userDataSource,
    required AvatarRemoteDataSource avatarDataSource,
    DateTime Function()? now,
  }) : _auth = authDataSource,
       _user = userDataSource,
       _avatar = avatarDataSource,
       _now = now ?? DateTime.now;

  final AuthRemoteDataSource _auth;
  final UserRemoteDataSource _user;
  final AvatarRemoteDataSource _avatar;
  final DateTime Function() _now;

  @override
  Stream<AuthStatus> watchAuthStatus() => _auth.authStateChanges().map(
    (uid) =>
        uid == null ? AuthStatus.unauthenticated : AuthStatus.authenticated,
  );

  @override
  Future<Result<List<Avatar>>> getAvatars() => guard(() async {
    final models = await _avatar.getAvatars();
    return models.map((model) => model.toEntity()).toList();
  });

  @override
  Future<Result<void>> completeOnboarding(OnboardingData data) =>
      guard(() async {
        final uid = await _auth.signInAnonymously();
        try {
          await _user.createUserWithProgress(
            uid,
            NewUserModel.fromOnboarding(data, _now()),
          );
        } catch (_) {
          await _rollback();
          rethrow;
        }
      });

  Future<void> _rollback() async {
    try {
      await _auth.deleteCurrentUser();
    } catch (error) {
      debugPrint('Rollback akun anonim gagal: $error');
    }
  }
}
