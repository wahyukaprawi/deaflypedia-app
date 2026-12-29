import 'package:deaflypedia_v2/core/error/guard.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:deaflypedia_v2/features/alphabet/data/data_sources/alphabet_remote_data_source.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/entities/alphabet_sign.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/repository/alphabet_repository.dart';

class AlphabetRepositoryImpl implements AlphabetRepository {
  AlphabetRepositoryImpl(this._remote);

  final AlphabetRemoteDataSource _remote;
  final Map<String, AlphabetSign> _cache = {};

  @override
  Future<Result<AlphabetSign>> getSign(String letter) async {
    if (_cache[letter] case final cached?) return Success(cached);
    final result = await guard(() => _remote.getSign(letter));
    if (result case Success(:final data)) _cache[letter] = data;
    return result;
  }
}
