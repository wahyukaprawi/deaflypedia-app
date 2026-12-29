part of 'alphabet_detail_cubit.dart';

enum AlphabetDetailStatus { loading, ready, failure }

final class AlphabetDetailState extends Equatable {
  const AlphabetDetailState({
    this.status = AlphabetDetailStatus.loading,
    this.sign,
    this.errorMessage,
  });

  final AlphabetDetailStatus status;
  final AlphabetSign? sign;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, sign, errorMessage];
}
