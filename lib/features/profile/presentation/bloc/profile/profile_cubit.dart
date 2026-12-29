import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/profile_update.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/user_profile.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/delete_account_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/update_avatar_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required this._getProfile,
    required this._updateProfile,
    required this._updateAvatar,
    required this._deleteAccount,
  }) : super(const ProfileState());

  final GetProfileUseCase _getProfile;
  final UpdateProfileUseCase _updateProfile;
  final UpdateAvatarUseCase _updateAvatar;
  final DeleteAccountUseCase _deleteAccount;

  Future<void> load() async {
    emit(const ProfileState());
    final result = await _getProfile(const NoParams());
    if (isClosed) return;
    emit(
      result.when(
        success: (profile) => ProfileState(
          status: ProfileStatus.ready,
          profile: profile,
          username: profile.username,
          ageText: profile.age.toString(),
          hearingLevel: profile.hearingLevel,
        ),
        failure: (failure) => ProfileState(
          status: ProfileStatus.failure,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  void usernameChanged(String value) => emit(
    state.copyWith(username: value, saveStatus: ProfileActionStatus.idle),
  );

  void ageChanged(String value) => emit(
    state.copyWith(ageText: value, saveStatus: ProfileActionStatus.idle),
  );

  void hearingLevelChanged(HearingLevel? value) {
    if (value == null) return;
    emit(
      state.copyWith(hearingLevel: value, saveStatus: ProfileActionStatus.idle),
    );
  }

  Future<void> save() async {
    final profile = state.profile;
    if (!state.canSave || profile == null) return;
    emit(state.copyWith(saveStatus: ProfileActionStatus.inProgress));

    final update = ProfileUpdate(
      username: state.username,
      age: state.age,
      hearingLevel: state.hearingLevel,
    );
    final result = await _updateProfile(update);
    if (isClosed) return;
    result.when(
      success: (_) {
        final saved = profile.copyWith(
          username: update.username.trim(),
          age: update.age,
          hearingLevel: update.hearingLevel,
        );
        emit(
          state.copyWith(
            profile: saved,
            username: saved.username,
            saveStatus: ProfileActionStatus.success,
          ),
        );
      },
      failure: (failure) => emit(
        state.copyWith(
          saveStatus: ProfileActionStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
    );
  }

  Future<void> selectAvatar(String url) async {
    final profile = state.profile;
    if (profile == null) return;
    emit(state.copyWith(profile: profile.copyWith(avatarUrl: () => url)));
    final result = await _updateAvatar(url);
    if (isClosed) return;
    result.when(
      success: (_) {},
      failure: (failure) {
        debugPrint('Gagal menyimpan avatar: ${failure.message}');
        final current = state.profile;
        if (current?.avatarUrl == url) {
          emit(
            state.copyWith(
              profile: current!.copyWith(avatarUrl: () => profile.avatarUrl),
            ),
          );
        }
      },
    );
  }

  Future<void> logout() async {
    if (state.logoutStatus == ProfileActionStatus.inProgress) return;
    emit(state.copyWith(logoutStatus: ProfileActionStatus.inProgress));
    final result = await _deleteAccount(const NoParams());
    if (isClosed) return;
    emit(
      result.when(
        success: (_) =>
            state.copyWith(logoutStatus: ProfileActionStatus.success),
        failure: (failure) => state.copyWith(
          logoutStatus: ProfileActionStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
    );
  }
}
