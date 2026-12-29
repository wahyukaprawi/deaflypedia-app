import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract interface class AuthRemoteDataSource {
  Stream<String?> authStateChanges();

  Future<String> signInAnonymously();

  Future<void> deleteCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._auth);

  final FirebaseAuth _auth;

  @override
  Stream<String?> authStateChanges() =>
      _auth.authStateChanges().map((user) => user?.uid);

  @override
  Future<String> signInAnonymously() async {
    final credential = await _auth.signInAnonymously();
    final uid = credential.user?.uid;
    if (uid == null) throw const AuthException('Gagal membuat akun.');
    return uid;
  }

  @override
  Future<void> deleteCurrentUser() async {
    await _auth.currentUser?.delete();
  }
}
