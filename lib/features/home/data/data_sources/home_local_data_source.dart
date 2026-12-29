import 'package:deaflypedia_v2/core/storage/prefs_service.dart';

abstract interface class HomeLocalDataSource {
  bool isCoachMarkShown(String uid);

  Future<void> markCoachMarkShown(String uid);
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  const HomeLocalDataSourceImpl(this._prefs);

  final PrefsService _prefs;

  @override
  bool isCoachMarkShown(String uid) => _prefs.isHomeCoachMarkShown(uid);

  @override
  Future<void> markCoachMarkShown(String uid) =>
      _prefs.setHomeCoachMarkShown(uid);
}
