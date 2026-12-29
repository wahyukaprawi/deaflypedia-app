import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/entities/alphabet_sign.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/repository/alphabet_repository.dart';

class GetAlphabetSignUseCase implements UseCase<AlphabetSign, String> {
  const GetAlphabetSignUseCase(this._repository);

  final AlphabetRepository _repository;

  @override
  Future<Result<AlphabetSign>> call(String letter) =>
      _repository.getSign(letter);
}
