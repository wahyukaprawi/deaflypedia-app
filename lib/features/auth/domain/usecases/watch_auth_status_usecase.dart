import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:deaflypedia_v2/features/auth/domain/repository/auth_repository.dart';

class WatchAuthStatusUseCase implements StreamUseCase<AuthStatus, NoParams> {
  const WatchAuthStatusUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Stream<AuthStatus> call(NoParams params) => _repository.watchAuthStatus();
}
