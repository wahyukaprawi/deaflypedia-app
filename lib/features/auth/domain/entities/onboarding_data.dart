import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:equatable/equatable.dart';

class OnboardingData extends Equatable {
  const OnboardingData({
    required this.username,
    required this.age,
    required this.hearingLevel,
    required this.avatarUrl,
  });

  final String username;
  final int age;
  final HearingLevel hearingLevel;
  final String avatarUrl;

  @override
  List<Object?> get props => [username, age, hearingLevel, avatarUrl];
}
