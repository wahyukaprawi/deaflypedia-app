import 'package:deaflypedia_v2/config/env/app_env.dart';
import 'package:deaflypedia_v2/config/routes/app_router.dart';
import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // BlocProvider global (AuthBloc) ditambahkan saat fitur Auth dibuat.
    return MaterialApp.router(
      title: AppEnv.current.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
    );
  }
}
