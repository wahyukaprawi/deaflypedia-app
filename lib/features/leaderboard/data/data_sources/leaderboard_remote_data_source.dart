import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/constants/firestore_collections.dart';
import 'package:deaflypedia_v2/features/leaderboard/data/models/leaderboard_entry_model.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard_entry.dart';

abstract interface class LeaderboardRemoteDataSource {
  Stream<List<LeaderboardEntry>> watchTopUsers(int limit);
}

class LeaderboardRemoteDataSourceImpl implements LeaderboardRemoteDataSource {
  const LeaderboardRemoteDataSourceImpl(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Stream<List<LeaderboardEntry>> watchTopUsers(int limit) => _firestore
      .collection(FirestoreCollections.users)
      .orderBy('xp', descending: true)
      .limit(limit)
      .snapshots()
      .map(
        (snapshot) => [
          for (final doc in snapshot.docs)
            LeaderboardEntryModel.fromMap(doc.id, doc.data()),
        ],
      );
}
