import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/category_progress.dart';
import 'package:deaflypedia_v2/features/home/domain/repository/home_repository.dart';

class WatchCategoryProgressUseCase
    implements StreamUseCase<List<CategoryProgress>, NoParams> {
  const WatchCategoryProgressUseCase(this._repository);

  final HomeRepository _repository;

  @override
  Stream<List<CategoryProgress>> call(NoParams params) =>
      _repository.watchCategoryProgress();
}
