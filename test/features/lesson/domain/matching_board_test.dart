import 'package:deaflypedia_v2/features/lesson/domain/entities/matching_board.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('pasangan pertama otomatis memasangkan sisanya', () {
    final board = const MatchingBoard().tapTop(0).tapBottom(1);

    expect(board.userMatches, {0: 1});
    expect(board.autoMatches, {1: 0});
    expect(board.allMatches, {0: 1, 1: 0});
    expect(board.markTop(0), MatchMark.matched);
    expect(board.markTop(1), MatchMark.auto);
    expect(board.markBottom(0), MatchMark.auto);
  });

  test('mulai dari bawah juga bisa', () {
    final board = const MatchingBoard().tapBottom(0).tapTop(0);

    expect(board.allMatches, {0: 0, 1: 1});
  });

  test('tap item yang sudah dipasangkan mengulang dari awal', () {
    final board = const MatchingBoard().tapTop(0).tapBottom(1).tapTop(1);

    expect(board.userMatches, isEmpty);
    expect(board.autoMatches, isEmpty);
    expect(board.selectedTop, 1);
    expect(board.markTop(1), MatchMark.selected);
  });

  test(
    'tap item terpasang saat ada pilihan langsung membuat pasangan baru',
    () {
      final board = const MatchingBoard()
          .tapTop(0)
          .tapBottom(1)
          .tapTop(1)
          .tapBottom(1);

      expect(board.userMatches, {1: 1});
      expect(board.autoMatches, {0: 0});
    },
  );

  test('tap ulang item terpilih tetap memilihnya', () {
    final board = const MatchingBoard().tapTop(0).tapTop(0);

    expect(board.selectedTop, 0);
    expect(board.hasMatch, isFalse);
  });
}
