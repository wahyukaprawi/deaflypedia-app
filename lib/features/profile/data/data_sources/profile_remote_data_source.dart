import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/constants/firestore_collections.dart';
import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

abstract interface class ProfileRemoteDataSource {
  String get currentUid;

  Future<Map<String, dynamic>?> getUser(String uid);

  Future<void> updateUser(String uid, Map<String, dynamic> data);

  Future<void> ensureOnline(String uid);

  Future<void> deleteProgress(String uid);

  Future<void> deleteUser(String uid);

  Future<void> deleteAuthUser();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  const ProfileRemoteDataSourceImpl(this._auth, this._firestore);

  static const int _batchLimit = 450;
  static const Duration _onlineTimeout = Duration(seconds: 10);
  static const GetOptions _fromServer = GetOptions(source: Source.server);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _userRef(String uid) =>
      _firestore.collection(FirestoreCollections.users).doc(uid);

  @override
  String get currentUid {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw const AuthException('Pengguna belum masuk.');
    return uid;
  }

  @override
  Future<Map<String, dynamic>?> getUser(String uid) async =>
      (await _userRef(uid).get()).data();

  @override
  Future<void> updateUser(String uid, Map<String, dynamic> data) =>
      _userRef(uid).update(data);

  @override
  Future<void> ensureOnline(String uid) =>
      _userRef(uid).get(_fromServer).timeout(_onlineTimeout);

  @override
  Future<void> deleteProgress(String uid) async {
    final progressRef = _userRef(uid).collection(FirestoreCollections.progress);
    final (progress, categories) = await (
      progressRef.get(_fromServer),
      _firestore.collection(FirestoreCollections.categories).get(_fromServer),
    ).wait;
    final categoryIds = {
      ...progress.docs.map((doc) => doc.id),
      ...categories.docs.map((doc) => doc.id),
    };
    final refs = <DocumentReference>[];
    for (final id in categoryIds) {
      final categoryRef = progressRef.doc(id);
      final lessons = await categoryRef
          .collection(FirestoreCollections.lessons)
          .get(_fromServer);
      refs
        ..addAll(lessons.docs.map((doc) => doc.reference))
        ..add(categoryRef);
    }
    for (var start = 0; start < refs.length; start += _batchLimit) {
      final batch = _firestore.batch();
      for (final ref in refs.skip(start).take(_batchLimit)) {
        batch.delete(ref);
      }
      await batch.commit();
    }
  }

  @override
  Future<void> deleteUser(String uid) => _userRef(uid).delete();

  @override
  Future<void> deleteAuthUser() async {
    final user = _auth.currentUser;
    if (user == null) return;
    try {
      await user.delete();
    } on FirebaseAuthException catch (error) {
      debugPrint('Hapus akun auth gagal, keluar saja: ${error.code}');
      await _auth.signOut();
    }
  }
}
