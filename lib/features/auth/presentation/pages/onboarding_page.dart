import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/widgets/df_back_header.dart';
import 'package:deaflypedia_v2/core/widgets/df_button.dart';
import 'package:deaflypedia_v2/core/widgets/df_loading.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/onboarding/onboarding_cubit.dart';
import 'package:deaflypedia_v2/features/auth/presentation/widgets/onboarding_age_step.dart';
import 'package:deaflypedia_v2/features/auth/presentation/widgets/onboarding_avatar_step.dart';
import 'package:deaflypedia_v2/features/auth/presentation/widgets/onboarding_hearing_level_step.dart';
import 'package:deaflypedia_v2/features/auth/presentation/widgets/onboarding_name_step.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<OnboardingCubit>()..loadAvatars(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  final PageController _pageController = PageController();
  bool _isLoadingShown = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onBack() {
    final handled = context.read<OnboardingCubit>().previousStep();
    if (!handled) context.pop();
  }

  void _onStepChanged(BuildContext context, OnboardingState state) {
    FocusScope.of(context).unfocus();
    _pageController.animateToPage(
      state.step.index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onSubmitChanged(BuildContext context, OnboardingState state) {
    if (state.submitStatus == SubmitStatus.submitting) {
      FocusScope.of(context).unfocus();
      _isLoadingShown = true;
      DfLoading.show(context);
      return;
    }

    if (_isLoadingShown) {
      _isLoadingShown = false;
      Navigator.of(context, rootNavigator: true).pop();
    }

    switch (state.submitStatus) {
      case SubmitStatus.success:
        context.go(AppRoutes.onboardingFinish, extra: state.username.trim());
      case SubmitStatus.failure:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Terjadi kesalahan saat menyimpan data: ${state.errorMessage}',
            ),
            duration: const Duration(seconds: 3),
          ),
        );
      case SubmitStatus.initial || SubmitStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<OnboardingCubit, OnboardingState>(
          listenWhen: (previous, current) => previous.step != current.step,
          listener: _onStepChanged,
        ),
        BlocListener<OnboardingCubit, OnboardingState>(
          listenWhen: (previous, current) =>
              previous.submitStatus != current.submitStatus,
          listener: _onSubmitChanged,
        ),
      ],
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _onBack();
        },
        child: Scaffold(
          body: Column(
            children: [
              const SizedBox(height: 50),
              BlocSelector<OnboardingCubit, OnboardingState, double>(
                selector: (state) => state.progress,
                builder: (context, progress) =>
                    DfBackHeader(progress: progress, onBack: _onBack),
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    OnboardingNameStep(),
                    OnboardingAgeStep(),
                    OnboardingHearingLevelStep(),
                    OnboardingAvatarStep(),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: BlocBuilder<OnboardingCubit, OnboardingState>(
                  builder: (context, state) {
                    final cubit = context.read<OnboardingCubit>();
                    return DfButton(
                      label: state.isLastStep ? 'Daftar' : 'Selanjutnya',
                      showArrow: true,
                      onPressed: !state.canContinue
                          ? null
                          : state.isLastStep
                          ? cubit.submit
                          : cubit.nextStep,
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
