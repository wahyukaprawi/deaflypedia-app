import 'package:deaflypedia_v2/features/home/domain/entities/category.dart';
import 'package:equatable/equatable.dart';

class CategoryProgress extends Equatable {
  const CategoryProgress({
    required this.category,
    required this.completed,
    required this.total,
    required this.isLocked,
  });

  final Category category;
  final int completed;
  final int total;
  final bool isLocked;

  double get progress => total == 0 ? 0 : completed / total;

  bool get hasProgress => progress > 0;

  static List<CategoryProgress> build(
    List<Category> categories,
    Map<String, List<bool>> completionByCategory,
  ) {
    return [
      for (final (index, category) in categories.indexed)
        CategoryProgress(
          category: category,
          completed: (completionByCategory[category.id] ?? const [])
              .where((done) => done)
              .length,
          total: (completionByCategory[category.id] ?? const []).length,
          isLocked:
              index != 0 &&
              (completionByCategory[categories[index - 1].id] ?? const []).any(
                (done) => !done,
              ),
        ),
    ];
  }

  @override
  List<Object?> get props => [category, completed, total, isLocked];
}
