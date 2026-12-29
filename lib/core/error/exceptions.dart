/// Exception yang dilempar oleh data source, lalu dipetakan menjadi
/// [Failure] di repository (lihat `guard`).
sealed class AppException implements Exception {
  const AppException([this.message]);

  final String? message;

  @override
  String toString() => '$runtimeType: $message';
}

final class ServerException extends AppException {
  const ServerException([super.message]);
}

final class AuthException extends AppException {
  const AuthException([super.message]);
}

final class NotFoundException extends AppException {
  const NotFoundException([super.message]);
}
