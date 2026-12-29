import 'package:package_info_plus/package_info_plus.dart';

class AppInfo {
  const AppInfo({required this.version});

  static Future<AppInfo> load() async {
    final info = await PackageInfo.fromPlatform();
    return AppInfo(version: info.version);
  }

  final String version;
}
