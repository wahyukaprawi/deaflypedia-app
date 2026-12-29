import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/onboarding/onboarding_cubit.dart';
import 'package:deaflypedia_v2/features/auth/presentation/widgets/onboarding_question.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingNameStep extends StatelessWidget {
  const OnboardingNameStep({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return OnboardingQuestion(
      title: 'Siapa nama Anda?',
      subtitle: 'Masukkan nama Anda pada kolom di bawah ini!',
      child: TextFormField(
        initialValue: cubit.state.username,
        keyboardType: TextInputType.name,
        style: onboardingInputStyle,
        maxLines: 1,
        cursorErrorColor: AppColors.primary,
        decoration: const InputDecoration(hintText: 'Nama'),
        onChanged: cubit.usernameChanged,
      ),
    );
  }
}
