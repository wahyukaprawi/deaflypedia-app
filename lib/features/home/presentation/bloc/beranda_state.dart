part of 'beranda_cubit.dart';

enum BerandaStatus { loading, ready, failure }

enum ClaimStatus { idle, claiming, claimed }

final class BerandaState extends Equatable {
  const BerandaState({
    this.stats,
    this.categories,
    this.canClaimBonus = false,
    this.claimStatus = ClaimStatus.idle,
    this.hasError = false,
  });

  final UserStats? stats;
  final List<CategoryProgress>? categories;
  final bool canClaimBonus;
  final ClaimStatus claimStatus;
  final bool hasError;

  BerandaStatus get status {
    if (stats != null && categories != null) return BerandaStatus.ready;
    if (hasError) return BerandaStatus.failure;
    return BerandaStatus.loading;
  }

  BerandaState copyWith({
    UserStats? stats,
    List<CategoryProgress>? categories,
    bool? canClaimBonus,
    ClaimStatus? claimStatus,
    bool? hasError,
  }) {
    return BerandaState(
      stats: stats ?? this.stats,
      categories: categories ?? this.categories,
      canClaimBonus: canClaimBonus ?? this.canClaimBonus,
      claimStatus: claimStatus ?? this.claimStatus,
      hasError: hasError ?? this.hasError,
    );
  }

  @override
  List<Object?> get props => [
    stats,
    categories,
    canClaimBonus,
    claimStatus,
    hasError,
  ];
}
