import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/constants/firestore_collections.dart';
import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:deaflypedia_v2/features/home/data/models/category_model.dart';
import 'package:deaflypedia_v2/features/home/data/models/user_stats_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rxdart/rxdart.dart';

abstract interface class HomeRemoteDataSource {
  String get currentUid;

  Stream<UserStatsModel> watchUserStats();

  Future<List<CategoryModel>> getCategories();

  Stream<Map<String, List<bool>>> watchLessonCompletion(
    List<String> categoryIds,
  );

  Future<bool> claimDailyBonus({
    required DateTime now,
    required int xp,
    required bool Function(DateTime? lastClaim) canClaim,
  });
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  @override
  String get currentUid {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw const AuthException('Pengguna belum masuk.');
    return uid;
  }

  DocumentReference<Map<String, dynamic>> get _userRef =>
      _firestore.collection(FirestoreCollections.users).doc(currentUid);

  @override
  Stream<UserStatsModel> watchUserStats() => Rx.defer(
    () => _userRef.snapshots().map(
      (snapshot) => UserStatsModel.fromFirestore(snapshot.data()),
    ),
  );

  @override
  Future<List<CategoryModel>> getCategories() async {
    final snapshot = await _firestore
        .collection(FirestoreCollections.categories)
        .orderBy('order')
        .get();
    return snapshot.docs
        .map((doc) => CategoryModel.fromFirestore(doc.id, doc.data()))
        .toList();
  }

  @override
  Stream<Map<String, List<bool>>> watchLessonCompletion(
    List<String> categoryIds,
  ) {
    if (categoryIds.isEmpty) return Stream.value(const {});
    return Rx.defer(() {
      final progressRef = _userRef.collection(FirestoreCollections.progress);
      return Rx.combineLatestList(
        categoryIds.map(
          (id) => progressRef
              .doc(id)
              .collection(FirestoreCollections.lessons)
              .snapshots()
              .map(
                (snapshot) => MapEntry(
                  id,
                  snapshot.docs
                      .map((doc) => doc.data()['isCompleted'] == true)
                      .toList(),
                ),
              ),
        ),
      ).map(Map.fromEntries);
    });
  }

  @override
  Future<bool> claimDailyBonus({
    required DateTime now,
    required int xp,
    required bool Function(DateTime? lastClaim) canClaim,
  }) {
    final userRef = _userRef;
    return _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(userRef);
      final data = snapshot.data();
      if (data == null) {
        throw const NotFoundException('Data pengguna tidak ditemukan.');
      }

      final lastClaim = data['lastClaim'];
      if (!canClaim(lastClaim is Timestamp ? lastClaim.toDate() : null)) {
        return false;
      }

      transaction.update(userRef, {
        'xp': ((data['xp'] as num?)?.toInt() ?? 0) + xp,
        'lastClaim': Timestamp.fromDate(now),
      });
      return true;
    });
  }
}
