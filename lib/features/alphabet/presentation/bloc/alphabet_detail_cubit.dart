import 'package:deaflypedia_v2/features/alphabet/domain/entities/alphabet_sign.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/usecases/get_alphabet_sign_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'alphabet_detail_state.dart';

class AlphabetDetailCubit extends Cubit<AlphabetDetailState> {
  AlphabetDetailCubit(this._getSign) : super(const AlphabetDetailState());

  final GetAlphabetSignUseCase _getSign;

  Future<void> load(String letter) async {
    emit(const AlphabetDetailState());
    final result = await _getSign(letter);
    if (isClosed) return;
    emit(
      result.when(
        success: (sign) =>
            AlphabetDetailState(status: AlphabetDetailStatus.ready, sign: sign),
        failure: (failure) => AlphabetDetailState(
          status: AlphabetDetailStatus.failure,
          errorMessage: failure.message,
        ),
      ),
    );
  }
}
