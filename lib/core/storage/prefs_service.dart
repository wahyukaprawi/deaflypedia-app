import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  const PrefsService(this._prefs);

  final SharedPreferences _prefs;

  static String _homeCoachMarkKey(String uid) => 'home_coach_mark_shown_$uid';

  bool isHomeCoachMarkShown(String uid) =>
      _prefs.getBool(_homeCoachMarkKey(uid)) ?? false;

  Future<void> setHomeCoachMarkShown(String uid) =>
      _prefs.setBool(_homeCoachMarkKey(uid), true);

  Future<void> clearUser(String uid) => _prefs.remove(_homeCoachMarkKey(uid));
}
