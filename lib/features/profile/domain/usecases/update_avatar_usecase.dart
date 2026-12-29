import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/repository/profile_repository.dart';

class UpdateAvatarUseCase implements UseCase<void, String> {
  const UpdateAvatarUseCase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Result<void>> call(String avatarUrl) =>
      _repository.updateAvatar(avatarUrl);
}
