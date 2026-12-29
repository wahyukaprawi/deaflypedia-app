import 'package:equatable/equatable.dart';

class UserStats extends Equatable {
  const UserStats({
    required this.username,
    required this.xp,
    required this.streak,
    required this.isyarat,
    this.lastClaim,
  });

  final String username;
  final int xp;
  final int streak;
  final int isyarat;
  final DateTime? lastClaim;

  @override
  List<Object?> get props => [username, xp, streak, isyarat, lastClaim];
}
