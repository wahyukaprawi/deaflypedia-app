import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/get_avatars_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'avatar_picker_state.dart';

class AvatarPickerCubit extends Cubit<AvatarPickerState> {
  AvatarPickerCubit(this._getAvatars) : super(const AvatarPickerState());

  final GetAvatarsUseCase _getAvatars;

  Future<void> load() async {
    emit(const AvatarPickerState());
    final result = await _getAvatars(const NoParams());
    if (isClosed) return;
    emit(
      result.when(
        success: (avatars) => AvatarPickerState(
          status: AvatarPickerStatus.ready,
          avatars: avatars,
        ),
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
