import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/constants/firestore_collections.dart';
import 'package:deaflypedia_v2/features/auth/data/models/avatar_model.dart';

abstract interface class AvatarRemoteDataSource {
  Future<List<AvatarModel>> getAvatars();
}

class AvatarRemoteDataSourceImpl implements AvatarRemoteDataSource {
  const AvatarRemoteDataSourceImpl(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<List<AvatarModel>> getAvatars() async {
    final snapshot = await _firestore
        .collection(FirestoreCollections.avatars)
        .get();
    return snapshot.docs
        .map((doc) => AvatarModel.fromFirestore(doc.id, doc.data()))
        .where((avatar) => avatar.avatarUrl.isNotEmpty)
        .toList();
  }
}
