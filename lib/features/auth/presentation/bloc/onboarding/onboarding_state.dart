part of 'onboarding_cubit.dart';

enum OnboardingStep { name, age, hearingLevel, avatar }

enum LoadStatus { initial, loading, success, failure }

enum SubmitStatus { initial, submitting, success, failure }

final class OnboardingState extends Equatable {
  const OnboardingState({
    this.step = OnboardingStep.name,
    this.username = '',
    this.ageText = '',
    this.hearingLevel,
    this.avatars = const [],
    this.avatarsStatus = LoadStatus.initial,
    this.selectedAvatar,
    this.submitStatus = SubmitStatus.initial,
    this.errorMessage,
  });

  final OnboardingStep step;
  final String username;
  final String ageText;
  final HearingLevel? hearingLevel;
  final List<Avatar> avatars;
  final LoadStatus avatarsStatus;
  final Avatar? selectedAvatar;
  final SubmitStatus submitStatus;
  final String? errorMessage;

  int? get age {
    final value = int.tryParse(ageText.trim());
    return value != null && value > 0 ? value : null;
  }

  double get progress => (step.index + 1) / OnboardingStep.values.length;

  bool get isLastStep => step == OnboardingStep.avatar;

  bool get canContinue => switch (step) {
    OnboardingStep.name => username.trim().isNotEmpty,
    OnboardingStep.age => age != null,
    OnboardingStep.hearingLevel => hearingLevel != null,
    OnboardingStep.avatar =>
      selectedAvatar != null && submitStatus != SubmitStatus.submitting,
  };

  OnboardingState copyWith({
    OnboardingStep? step,
    String? username,
    String? ageText,
    HearingLevel? hearingLevel,
    List<Avatar>? avatars,
    LoadStatus? avatarsStatus,
    Avatar? Function()? selectedAvatar,
    SubmitStatus? submitStatus,
    String? Function()? errorMessage,
  }) {
    return OnboardingState(
      step: step ?? this.step,
      username: username ?? this.username,
      ageText: ageText ?? this.ageText,
      hearingLevel: hearingLevel ?? this.hearingLevel,
      avatars: avatars ?? this.avatars,
      avatarsStatus: avatarsStatus ?? this.avatarsStatus,
      selectedAvatar: selectedAvatar != null
          ? selectedAvatar()
          : this.selectedAvatar,
      submitStatus: submitStatus ?? this.submitStatus,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    step,
    username,
    ageText,
    hearingLevel,
    avatars,
    avatarsStatus,
    selectedAvatar,
    submitStatus,
    errorMessage,
  ];
}
