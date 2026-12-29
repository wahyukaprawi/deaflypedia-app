import 'package:deaflypedia_v2/features/leaderboard/data/models/leaderboard_entry_model.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('membaca data lengkap', () {
    expect(
      LeaderboardEntryModel.fromMap('u1', const {
        'username': 'Budi',
        'avatar': 'https://a.png',
        'xp': 120,
      }),
      const LeaderboardEntry(
        uid: 'u1',
        username: 'Budi',
        avatarUrl: 'https://a.png',
        xp: 120,
      ),
    );
  });

  test('field kosong atau salah tipe memakai nilai bawaan', () {
    expect(
      LeaderboardEntryModel.fromMap('u2', const {'avatar': '', 'xp': 'x'}),
      const LeaderboardEntry(
        uid: 'u2',
        username: 'guest',
        avatarUrl: null,
        xp: 0,
      ),
    );
  });

  test('xp desimal dibulatkan ke int', () {
    expect(LeaderboardEntryModel.fromMap('u3', const {'xp': 120.0}).xp, 120);
  });
}
