part of 'avatar_picker_cubit.dart';

enum AvatarPickerStatus { loading, ready, failure }

final class AvatarPickerState extends Equatable {
  const AvatarPickerState({
    this.status = AvatarPickerStatus.loading,
    this.avatars = const [],
    this.selectedIndex,
  });

  final AvatarPickerStatus status;
  final List<Avatar> avatars;
  final int? selectedIndex;

  @override
  List<Object?> get props => [status, avatars, selectedIndex];
}
