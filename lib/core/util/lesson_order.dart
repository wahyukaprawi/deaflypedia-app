int lessonNumber(String id) =>
    int.tryParse(RegExp(r'(\d+)$').firstMatch(id)?.group(1) ?? '') ?? 0;

List<String> sortLessonIds(Iterable<String> ids) {
  return ids.toList()..sort((a, b) {
    final byNumber = lessonNumber(a).compareTo(lessonNumber(b));
    return byNumber != 0 ? byNumber : a.compareTo(b);
  });
}
