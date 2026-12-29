import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/constants/firestore_collections.dart';
import 'package:deaflypedia_v2/core/error/exceptions.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/entities/alphabet_sign.dart';

abstract interface class AlphabetRemoteDataSource {
  Future<AlphabetSign> getSign(String letter);
}

class AlphabetRemoteDataSourceImpl implements AlphabetRemoteDataSource {
  const AlphabetRemoteDataSourceImpl(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<AlphabetSign> getSign(String letter) async {
    final doc = await _firestore
        .collection(FirestoreCollections.alphabet)
        .doc(letter)
        .get();
    final url = doc.data()?['gifUrl'];
    if (url is! String || url.isEmpty) {
      throw const NotFoundException('Isyarat huruf tidak ditemukan');
    }
    return AlphabetSign(letter: letter, videoUrl: url);
  }
}
