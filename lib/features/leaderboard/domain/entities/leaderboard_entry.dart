import 'package:equatable/equatable.dart';

class LeaderboardEntry extends Equatable {
  const LeaderboardEntry({
    required this.uid,
    required this.username,
    required this.avatarUrl,
    required this.xp,
  });

  final String uid;
  final String username;
  final String? avatarUrl;
  final int xp;

  @override
  List<Object?> get props => [uid, username, avatarUrl, xp];
}
