import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:equatable/equatable.dart';

abstract interface class UseCase<T, Params> {
  Future<Result<T>> call(Params params);
}

abstract interface class StreamUseCase<T, Params> {
  Stream<T> call(Params params);
}

final class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
