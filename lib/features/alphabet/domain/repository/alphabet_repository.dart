import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/entities/alphabet_sign.dart';

abstract interface class AlphabetRepository {
  Future<Result<AlphabetSign>> getSign(String letter);
}
