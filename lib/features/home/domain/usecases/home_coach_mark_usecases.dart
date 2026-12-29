import 'package:deaflypedia_v2/features/home/domain/repository/home_repository.dart';

class IsHomeCoachMarkShownUseCase {
  const IsHomeCoachMarkShownUseCase(this._repository);

  final HomeRepository _repository;

  bool call() => _repository.isCoachMarkShown();
}

class MarkHomeCoachMarkShownUseCase {
  const MarkHomeCoachMarkShownUseCase(this._repository);

  final HomeRepository _repository;

  Future<void> call() => _repository.markCoachMarkShown();
}
