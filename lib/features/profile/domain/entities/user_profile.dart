import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.username,
    required this.age,
    required this.hearingLevel,
    required this.avatarUrl,
  });

  final String username;
  final int age;
  final HearingLevel? hearingLevel;
  final String? avatarUrl;

  UserProfile copyWith({
    String? username,
    int? age,
    HearingLevel? hearingLevel,
    String? Function()? avatarUrl,
  }) {
    return UserProfile(
      username: username ?? this.username,
      age: age ?? this.age,
      hearingLevel: hearingLevel ?? this.hearingLevel,
      avatarUrl: avatarUrl != null ? avatarUrl() : this.avatarUrl,
    );
  }

  @override
  List<Object?> get props => [username, age, hearingLevel, avatarUrl];
}
