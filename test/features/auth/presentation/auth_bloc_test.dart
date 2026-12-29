import 'package:bloc_test/bloc_test.dart';
import 'package:deaflypedia_v2/core/usecase/usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/watch_auth_status_usecase.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockWatch extends Mock implements WatchAuthStatusUseCase {}

void main() {
  late _MockWatch watch;

  setUp(() => watch = _MockWatch());

  test('state awal unknown', () {
    expect(AuthBloc(watch).state, const AuthState.unknown());
  });

  blocTest<AuthBloc, AuthState>(
    'AuthStarted mengikuti stream status login',
    setUp: () => when(() => watch(const NoParams())).thenAnswer(
      (_) => Stream.fromIterable([
        AuthStatus.unauthenticated,
        AuthStatus.authenticated,
      ]),
    ),
    build: () => AuthBloc(watch),
    act: (bloc) => bloc.add(const AuthStarted()),
    expect: () => const [
      AuthState(AuthStatus.unauthenticated),
      AuthState(AuthStatus.authenticated),
    ],
  );
}
