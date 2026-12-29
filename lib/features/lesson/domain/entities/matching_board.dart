import 'package:equatable/equatable.dart';

enum MatchMark { none, selected, matched, auto }

class MatchingBoard extends Equatable {
  const MatchingBoard({
    this.userMatches = const {},
    this.autoMatches = const {},
    this.selectedTop,
    this.selectedBottom,
  });

  final Map<int, int> userMatches;
  final Map<int, int> autoMatches;
  final int? selectedTop;
  final int? selectedBottom;

  Map<int, int> get allMatches => {...userMatches, ...autoMatches};

  bool get hasMatch => userMatches.isNotEmpty;

  bool _isUsed(int index) =>
      userMatches.containsKey(index) ||
      userMatches.containsValue(index) ||
      autoMatches.containsKey(index) ||
      autoMatches.containsValue(index);

  MatchingBoard tapTop(int index) {
    if (selectedTop == index || _isUsed(index)) {
      final bottom = selectedBottom;
      return bottom != null
          ? const MatchingBoard()._match(index, bottom)
          : MatchingBoard(selectedTop: index);
    }
    if (selectedBottom case final bottom?) return _match(index, bottom);
    return MatchingBoard(
      userMatches: userMatches,
      autoMatches: autoMatches,
      selectedTop: index,
    );
  }

  MatchingBoard tapBottom(int index) {
    if (selectedBottom == index || _isUsed(index)) {
      final top = selectedTop;
      return top != null
          ? const MatchingBoard()._match(top, index)
          : MatchingBoard(selectedBottom: index);
    }
    if (selectedTop case final top?) return _match(top, index);
    return MatchingBoard(
      userMatches: userMatches,
      autoMatches: autoMatches,
      selectedBottom: index,
    );
  }

  MatchingBoard _match(int top, int bottom) {
    final user = {...userMatches, top: bottom};
    final auto = {...autoMatches};
    final otherTop = 1 - top;
    if ((top == 0 || top == 1) &&
        (bottom == 0 || bottom == 1) &&
        !user.containsKey(otherTop)) {
      auto[otherTop] = 1 - bottom;
    }
    return MatchingBoard(userMatches: user, autoMatches: auto);
  }

  MatchMark markTop(int index) => _mark(
    selected: selectedTop == index,
    user: userMatches.containsKey(index),
    auto: autoMatches.containsKey(index),
  );

  MatchMark markBottom(int index) => _mark(
    selected: selectedBottom == index,
    user: userMatches.containsValue(index),
    auto: autoMatches.containsValue(index),
  );

  MatchMark _mark({
    required bool selected,
    required bool user,
    required bool auto,
  }) {
    if (auto && !user) return MatchMark.auto;
    if (user) return MatchMark.matched;
    if (selected) return MatchMark.selected;
    return MatchMark.none;
  }

  @override
  List<Object?> get props => [
    userMatches,
    autoMatches,
    selectedTop,
    selectedBottom,
  ];
}
