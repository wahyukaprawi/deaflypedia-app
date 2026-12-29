import 'package:deaflypedia_v2/app.dart';
import 'package:deaflypedia_v2/config/env/app_env.dart';
import 'package:deaflypedia_v2/config/env/firebase_options.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

Future<void> bootstrap(AppEnv env) async {
  WidgetsFlutterBinding.ensureInitialized();

  AppEnv.init(env);

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await configureDependencies();

  runApp(const App());
}
