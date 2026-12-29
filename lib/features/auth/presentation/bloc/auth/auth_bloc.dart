import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/watch_auth_status_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._watchAuthStatus) : super(const AuthState.unknown()) {
    on<AuthStarted>(_onStarted);
  }

  final WatchAuthStatusUseCase _watchAuthStatus;

  Future<void> _onStarted(AuthStarted event, Emitter<AuthState> emit) {
    return emit.forEach<AuthStatus>(
      _watchAuthStatus(const NoParams()),
      onData: AuthState.new,
    );
  }
}
