import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:deaflypedia_v2/core/error/failures.dart';
import 'package:deaflypedia_v2/core/error/result.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/foundation.dart';

/// Dipakai di RepositoryImpl: menjalankan [action] dan memetakan semua
/// exception (Firebase / [AppException]) menjadi [Failure].
Future<Result<T>> guard<T>(Future<T> Function() action) async {
  try {
    return Success(await action());
  } catch (error, stack) {
    debugPrint('guard: $error\n$stack');
    return Fail(mapErrorToFailure(error));
  }
}

Failure mapErrorToFailure(Object error) {
  return switch (error) {
    AuthException(:final message) => AuthFailure(
      message ?? 'Autentikasi gagal.',
    ),
    NotFoundException(:final message) => NotFoundFailure(
      message ?? 'Data tidak ditemukan.',
    ),
    ServerException(:final message) => ServerFailure(
      message ?? 'Terjadi kesalahan pada server.',
    ),
    fb.FirebaseAuthException(code: 'network-request-failed') =>
      const NetworkFailure(),
    fb.FirebaseAuthException() => const AuthFailure(),
    FirebaseException(code: 'unavailable') => const NetworkFailure(),
    FirebaseException(code: 'not-found') => const NotFoundFailure(),
    FirebaseException() => const ServerFailure(),
    _ => const UnknownFailure(),
  };
}
