import 'package:deaflypedia_v2/core/error/failures.dart';

/// Hasil dari use case / repository: [Success] atau [Fail].
///
/// Use case tidak pernah melempar exception ke presentation.
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;

  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) {
    return switch (this) {
      Success<T>(:final data) => success(data),
      Fail<T>(failure: final f) => failure(f),
    };
  }
}

final class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

final class Fail<T> extends Result<T> {
  const Fail(this.failure);

  final Failure failure;
}
