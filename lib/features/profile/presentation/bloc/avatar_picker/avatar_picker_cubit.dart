import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/get_avatars_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'avatar_picker_state.dart';

class AvatarPickerCubit extends Cubit<AvatarPickerState> {
  AvatarPickerCubit(this._getAvatars) : super(const AvatarPickerState());

  final GetAvatarsUseCase _getAvatars;
  String? _currentUrl;

  Future<void> load({String? currentUrl}) async {
    if (currentUrl != null) _currentUrl = currentUrl;
    emit(const AvatarPickerState());
    final result = await _getAvatars(const NoParams());
    if (isClosed) return;
    emit(
      result.when(
        success: (avatars) {
          final index = avatars.indexWhere((a) => a.url == _currentUrl);
          return AvatarPickerState(
            status: AvatarPickerStatus.ready,
            avatars: avatars,
            selectedIndex: index < 0 ? null : index,
          );
        },
        failure: (_) =>
            const AvatarPickerState(status: AvatarPickerStatus.failure),
      ),
    );
  }

  Avatar? toggle(int index) {
    if (state.selectedIndex == index) {
      emit(AvatarPickerState(status: state.status, avatars: state.avatars));
      return null;
    }
    emit(
      AvatarPickerState(
        status: state.status,
        avatars: state.avatars,
        selectedIndex: index,
      ),
    );
    return state.avatars[index];
  }
}
