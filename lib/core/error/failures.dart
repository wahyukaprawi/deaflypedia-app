import 'package:equatable/equatable.dart';

/// Kegagalan yang dikembalikan ke domain/presentation lewat [Result].
sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// Error dari Firestore / server.
final class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Terjadi kesalahan pada server.']);
}

/// Error dari Firebase Auth.
final class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Autentikasi gagal.']);
}

/// Tidak ada koneksi internet.
final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Periksa koneksi internet Anda.']);
}

/// Data tidak ditemukan.
final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Data tidak ditemukan.']);
}

/// Input tidak valid (validasi di use case).
final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Terjadi kesalahan. Coba lagi.']);
}
