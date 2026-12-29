import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';

class UserStatsModel {
  const UserStatsModel({
    required this.username,
    required this.xp,
    required this.streak,
    required this.isyarat,
    this.lastClaim,
  });

  factory UserStatsModel.fromFirestore(Map<String, dynamic>? json) {
    final data = json ?? const <String, dynamic>{};
    final lastClaim = data['lastClaim'];
    return UserStatsModel(
      username: data['username'] as String? ?? 'User',
      xp: (data['xp'] as num?)?.toInt() ?? 0,
      streak: (data['streak'] as num?)?.toInt() ?? 0,
      isyarat: (data['isyarat'] as num?)?.toInt() ?? 0,
      lastClaim: lastClaim is Timestamp ? lastClaim.toDate() : null,
    );
  }

  final String username;
  final int xp;
  final int streak;
  final int isyarat;
  final DateTime? lastClaim;

  UserStats toEntity() => UserStats(
    username: username,
    xp: xp,
    streak: streak,
    isyarat: isyarat,
    lastClaim: lastClaim,
  );
}
