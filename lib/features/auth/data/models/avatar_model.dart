import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';

class AvatarModel {
  const AvatarModel({required this.id, required this.avatarUrl});

  factory AvatarModel.fromFirestore(String id, Map<String, dynamic> json) =>
      AvatarModel(id: id, avatarUrl: json['avatarUrl'] as String? ?? '');

  final String id;
  final String avatarUrl;

  Avatar toEntity() => Avatar(id: id, url: avatarUrl);
}
