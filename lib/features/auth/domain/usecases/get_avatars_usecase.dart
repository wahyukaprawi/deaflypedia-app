import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/domain/repository/auth_repository.dart';

class GetAvatarsUseCase implements UseCase<List<Avatar>, NoParams> {
  const GetAvatarsUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Result<List<Avatar>>> call(NoParams params) =>
      _repository.getAvatars();
}
