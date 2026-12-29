import 'package:deaflypedia_v2/bootstrap.dart';
import 'package:deaflypedia_v2/config/env/app_env.dart';

/// Catatan: masih memakai Firebase prod (project dev belum dipisah).
Future<void> main() => bootstrap(AppEnv.dev);
