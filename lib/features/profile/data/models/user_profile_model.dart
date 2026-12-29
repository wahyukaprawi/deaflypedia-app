import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/profile_update.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/user_profile.dart';

abstract final class UserProfileModel {
  static UserProfile fromMap(Map<String, dynamic>? data) {
    final username = data?['username'];
    final age = data?['age'];
    final avatar = data?['avatar'];
    return UserProfile(
      username: username is String && username.isNotEmpty ? username : 'guest',
      age: switch (age) {
        final num value => value.toInt(),
        final String value => int.tryParse(value) ?? 0,
        _ => 0,
      },
      hearingLevel: HearingLevel.fromValue(data?['klasifikasi'] as String?),
      avatarUrl: avatar is String && avatar.isNotEmpty ? avatar : null,
    );
  }

  static Map<String, dynamic> toUpdate(ProfileUpdate update) => {
    'username': update.username,
    'age': update.age,
    if (update.hearingLevel case final level?) 'klasifikasi': level.value,
  };
}
