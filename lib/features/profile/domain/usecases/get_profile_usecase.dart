import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/user_profile.dart';
import 'package:deaflypedia_v2/features/profile/domain/repository/profile_repository.dart';

class GetProfileUseCase implements UseCase<UserProfile, NoParams> {
  const GetProfileUseCase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Result<UserProfile>> call(NoParams params) => _repository.getProfile();
}
