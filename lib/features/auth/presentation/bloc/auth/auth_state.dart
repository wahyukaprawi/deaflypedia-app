part of 'auth_bloc.dart';

final class AuthState extends Equatable {
  const AuthState(this.status);

  const AuthState.unknown() : status = AuthStatus.unknown;

  final AuthStatus status;

  @override
  List<Object?> get props => [status];
}
