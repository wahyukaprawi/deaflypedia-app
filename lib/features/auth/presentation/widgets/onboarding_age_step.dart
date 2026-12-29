import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/onboarding/onboarding_cubit.dart';
import 'package:deaflypedia_v2/features/auth/presentation/widgets/onboarding_question.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingAgeStep extends StatelessWidget {
  const OnboardingAgeStep({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return OnboardingQuestion(
      title: 'Berapa umur Anda saat ini?',
      subtitle: 'Masukkan umur Anda pada kolom di bawah ini!',
      child: TextFormField(
        initialValue: cubit.state.ageText,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(3),
        ],
        style: onboardingInputStyle,
        maxLines: 1,
        cursorErrorColor: AppColors.primary,
        decoration: const InputDecoration(hintText: 'Umur'),
        onChanged: cubit.ageChanged,
      ),
    );
  }
}
