import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/onboarding_data.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/complete_onboarding_usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/get_avatars_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit({
    required this._getAvatars,
    required this._completeOnboarding,
  }) : super(const OnboardingState());

  final GetAvatarsUseCase _getAvatars;
  final CompleteOnboardingUseCase _completeOnboarding;

  void usernameChanged(String value) => emit(state.copyWith(username: value));

  void ageChanged(String value) => emit(state.copyWith(ageText: value));

  void hearingLevelChanged(HearingLevel? value) {
    if (value != null) emit(state.copyWith(hearingLevel: value));
  }

  void avatarToggled(Avatar avatar) => emit(
    state.copyWith(
      selectedAvatar: () => state.selectedAvatar == avatar ? null : avatar,
    ),
  );

  Future<void> loadAvatars() async {
    if (state.avatarsStatus == LoadStatus.loading) return;
    emit(state.copyWith(avatarsStatus: LoadStatus.loading));

    final result = await _getAvatars(const NoParams());
    emit(
      result.when(
        success: (avatars) =>
            state.copyWith(avatars: avatars, avatarsStatus: LoadStatus.success),
        failure: (_) => state.copyWith(avatarsStatus: LoadStatus.failure),
      ),
    );
  }

  void nextStep() {
    if (!state.canContinue || state.isLastStep) return;
    emit(state.copyWith(step: OnboardingStep.values[state.step.index + 1]));
  }

  bool previousStep() {
    if (state.submitStatus == SubmitStatus.submitting) return true;
    if (state.step == OnboardingStep.name) return false;
    emit(state.copyWith(step: OnboardingStep.values[state.step.index - 1]));
    return true;
  }

  Future<void> submit() async {
    final age = state.age;
    final hearingLevel = state.hearingLevel;
    final avatar = state.selectedAvatar;
    if (!state.isLastStep ||
        !state.canContinue ||
        age == null ||
        hearingLevel == null ||
        avatar == null) {
      return;
    }

    emit(
      state.copyWith(
        submitStatus: SubmitStatus.submitting,
        errorMessage: () => null,
      ),
    );

    final result = await _completeOnboarding(
      OnboardingData(
        username: state.username,
        age: age,
        hearingLevel: hearingLevel,
        avatarUrl: avatar.url,
      ),
    );

    emit(
      result.when(
        success: (_) => state.copyWith(submitStatus: SubmitStatus.success),
        failure: (failure) => state.copyWith(
          submitStatus: SubmitStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
    );
  }
}
