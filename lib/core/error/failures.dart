import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Terjadi kesalahan pada server.']);
}

final class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Autentikasi gagal.']);
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Periksa koneksi internet Anda.']);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Data tidak ditemukan.']);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Terjadi kesalahan. Coba lagi.']);
}
