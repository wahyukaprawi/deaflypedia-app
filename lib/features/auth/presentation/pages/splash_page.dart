import 'dart:async';

import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/auth_status.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  static const Duration delay = Duration(seconds: 3);

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _handle(context.read<AuthBloc>().state.status);
  }

  void _handle(AuthStatus status) {
    if (status != AuthStatus.unauthenticated) {
      _timer?.cancel();
      _timer = null;
      return;
    }
    _timer ??= Timer(SplashPage.delay, () {
      if (mounted) context.go(AppRoutes.intro);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) => _handle(state.status),
      builder: (context, state) {
        if (state.status != AuthStatus.unauthenticated) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation(AppColors.primaryLight),
              ),
            ),
          );
        }
        return Scaffold(
          body: Center(child: Text('Deaflypedia', style: AppTextStyles.brand)),
        );
      },
    );
  }
}
