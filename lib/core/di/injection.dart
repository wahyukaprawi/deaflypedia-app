import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/storage/prefs_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service locator global.
final GetIt sl = GetIt.instance;

/// Registrasi dependency. Tiap fitur menambah fungsi `_initXxx()` sendiri
/// (data source → repository → use case → bloc/cubit).
Future<void> configureDependencies() async {
  await _initCore();
}

Future<void> _initCore() async {
  final prefs = await SharedPreferences.getInstance();

  sl
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance)
    ..registerLazySingleton<SharedPreferences>(() => prefs)
    ..registerLazySingleton<PrefsService>(() => PrefsService(sl()));
}
