import 'package:deaflypedia_v2/config/env/app_env.dart';
import 'package:deaflypedia_v2/config/routes/app_router.dart';
import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/network/network_cubit.dart';
import 'package:deaflypedia_v2/core/widgets/no_connection_overlay.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final AuthBloc _authBloc = sl<AuthBloc>()..add(const AuthStarted());
  late final GoRouter _router = AppRouter.create(_authBloc);
  late final NetworkCubit _networkCubit = sl<NetworkCubit>()..start();

  @override
  void dispose() {
    _router.dispose();
    _authBloc.close();
    _networkCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _authBloc),
        BlocProvider.value(value: _networkCubit),
      ],
      child: MaterialApp.router(
        title: AppEnv.current.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: _router,
        builder: (context, child) =>
            NoConnectionOverlay(child: child ?? const SizedBox.shrink()),
      ),
    );
  }
}
