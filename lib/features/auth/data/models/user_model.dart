import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/onboarding_data.dart';

class NewUserModel {
  const NewUserModel({
    required this.username,
    required this.age,
    required this.klasifikasi,
    required this.avatar,
    required this.today,
  });

  factory NewUserModel.fromOnboarding(OnboardingData data, DateTime now) =>
      NewUserModel(
        username: data.username,
        age: data.age,
        klasifikasi: data.hearingLevel.value,
        avatar: data.avatarUrl,
        today: DateTime(now.year, now.month, now.day),
      );

  final String username;
  final int age;
  final String klasifikasi;
  final String avatar;

  final DateTime today;

  Map<String, dynamic> toFirestore() => {
    'username': username,
    'age': age,
    'klasifikasi': klasifikasi,
    'avatar': avatar,
    'xp': 0,
    'streak': 1,
    'isyarat': 0,
    'createdAt': FieldValue.serverTimestamp(),
    'lastActivityDate': Timestamp.fromDate(today),
  };
}
