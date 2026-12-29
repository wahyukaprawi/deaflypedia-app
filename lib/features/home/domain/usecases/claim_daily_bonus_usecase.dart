import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/repository/home_repository.dart';

class ClaimDailyBonusUseCase implements UseCase<bool, DateTime> {
  const ClaimDailyBonusUseCase(this._repository);

  final HomeRepository _repository;

  @override
  Future<Result<bool>> call(DateTime now) => _repository.claimDailyBonus(now);
}
