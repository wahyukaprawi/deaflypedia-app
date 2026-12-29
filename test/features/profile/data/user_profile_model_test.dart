import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/profile/data/models/user_profile_model.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/profile_update.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/user_profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('membaca dokumen lengkap', () {
    expect(
      UserProfileModel.fromMap(const {
        'username': 'Budi',
        'age': 20,
        'klasifikasi': '26-40 dB',
        'avatar': 'https://a.png',
      }),
      const UserProfile(
        username: 'Budi',
        age: 20,
        hearingLevel: HearingLevel.moderate,
        avatarUrl: 'https://a.png',
      ),
    );
  });

  test('data lama V1 tetap aman', () {
    expect(
      UserProfileModel.fromMap(const {'age': '17', 'klasifikasi': '0 db'}),
      const UserProfile(
        username: 'guest',
        age: 17,
        hearingLevel: null,
        avatarUrl: null,
      ),
    );
    expect(UserProfileModel.fromMap(null).age, 0);
  });

  test('update tidak menimpa klasifikasi jika belum dipilih', () {
    expect(
      UserProfileModel.toUpdate(
        const ProfileUpdate(username: 'Budi', age: 20, hearingLevel: null),
      ),
      {'username': 'Budi', 'age': 20},
    );
    expect(
      UserProfileModel.toUpdate(
        const ProfileUpdate(
          username: 'Budi',
          age: 20,
          hearingLevel: HearingLevel.profound,
        ),
      )['klasifikasi'],
      '>90 dB',
    );
  });
}
