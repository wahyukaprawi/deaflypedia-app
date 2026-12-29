import 'package:deaflypedia_v2/config/env/flavor.dart';

/// Konfigurasi per flavor.
///
/// Saat ini dev dan prod masih memakai Firebase project yang sama (prod),
/// karena project dev belum dipisahkan.
final class AppEnv {
  const AppEnv._({
    required this.flavor,
    required this.appName,
    required this.enableLogging,
  });

  final Flavor flavor;
  final String appName;
  final bool enableLogging;

  bool get isProd => flavor == Flavor.prod;

  static const AppEnv dev = AppEnv._(
    flavor: Flavor.dev,
    appName: 'Deaflypedia Dev',
    enableLogging: true,
  );

  static const AppEnv prod = AppEnv._(
    flavor: Flavor.prod,
    appName: 'Deaflypedia',
    enableLogging: false,
  );

  static AppEnv _current = prod;

  static AppEnv get current => _current;

  static void init(AppEnv env) => _current = env;
}
