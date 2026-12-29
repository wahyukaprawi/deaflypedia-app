import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:equatable/equatable.dart';

class ProfileUpdate extends Equatable {
  const ProfileUpdate({
    required this.username,
    required this.age,
    required this.hearingLevel,
  });

  final String username;
  final int age;
  final HearingLevel? hearingLevel;

  @override
  List<Object?> get props => [username, age, hearingLevel];
}
