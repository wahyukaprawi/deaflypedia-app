import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  test('tiga teratas masuk podium, sisanya diberi nomor mulai 4', () {
    final board = Leaderboard.fromRanked(tEntries(5));

    expect(board.podium.map((r) => r.rank), [1, 2, 3]);
    expect(board.others.map((r) => r.rank), [4, 5]);
    expect(board.others.first.entry.username, 'User 4');
  });

  test('kurang dari tiga pengguna', () {
    final board = Leaderboard.fromRanked(tEntries(2));

    expect(board.podium, hasLength(2));
    expect(board.others, isEmpty);
    expect(board.rank(3), isNull);
    expect(board.rank(2)?.entry.username, 'User 2');
  });

  test('kosong', () {
    expect(Leaderboard.fromRanked(const []).isEmpty, isTrue);
  });
}
