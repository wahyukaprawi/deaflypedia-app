import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/entities/profile_update.dart';
import 'package:deaflypedia_v2/features/profile/domain/repository/profile_repository.dart';

class UpdateProfileUseCase implements UseCase<void, ProfileUpdate> {
  const UpdateProfileUseCase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Result<void>> call(ProfileUpdate params) {
    final username = params.username.trim();
    if (username.isEmpty) {
      return Future.value(const Fail(ValidationFailure('Nama wajib diisi.')));
    }
    if (params.age <= 0) {
      return Future.value(const Fail(ValidationFailure('Umur tidak valid.')));
    }
    return _repository.updateProfile(
      ProfileUpdate(
        username: username,
        age: params.age,
        hearingLevel: params.hearingLevel,
      ),
    );
  }
}
