part of 'profile_cubit.dart';

enum ProfileStatus { loading, ready, failure }

enum ProfileActionStatus { idle, inProgress, success, failure }

final class ProfileState extends Equatable {
  const ProfileState({
    this.status = ProfileStatus.loading,
    this.profile,
    this.username = '',
    this.ageText = '',
    this.hearingLevel,
    this.saveStatus = ProfileActionStatus.idle,
    this.logoutStatus = ProfileActionStatus.idle,
    this.errorMessage,
  });

  final ProfileStatus status;
  final UserProfile? profile;
  final String username;
  final String ageText;
  final HearingLevel? hearingLevel;
  final ProfileActionStatus saveStatus;
  final ProfileActionStatus logoutStatus;
  final String? errorMessage;

  int get age => int.tryParse(ageText) ?? 0;

  bool get isChanged {
    final saved = profile;
    if (saved == null) return false;
    return username.trim() != saved.username ||
        ageText.trim() != saved.age.toString() ||
        hearingLevel != saved.hearingLevel;
  }

  bool get isValid => username.trim().isNotEmpty && age > 0;

  bool get canSave =>
      isChanged && isValid && saveStatus != ProfileActionStatus.inProgress;

  ProfileState copyWith({
    ProfileStatus? status,
    UserProfile? profile,
    String? username,
    String? ageText,
    HearingLevel? hearingLevel,
    ProfileActionStatus? saveStatus,
    ProfileActionStatus? logoutStatus,
    String? Function()? errorMessage,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      username: username ?? this.username,
      ageText: ageText ?? this.ageText,
      hearingLevel: hearingLevel ?? this.hearingLevel,
      saveStatus: saveStatus ?? this.saveStatus,
      logoutStatus: logoutStatus ?? this.logoutStatus,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    profile,
    username,
    ageText,
    hearingLevel,
    saveStatus,
    logoutStatus,
    errorMessage,
  ];
}
