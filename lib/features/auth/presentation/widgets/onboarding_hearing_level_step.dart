import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/onboarding/onboarding_cubit.dart';
import 'package:deaflypedia_v2/features/auth/presentation/widgets/onboarding_question.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingHearingLevelStep extends StatelessWidget {
  const OnboardingHearingLevelStep({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return OnboardingQuestion(
      title: 'Seberapa besar gangguan\npendengaranmu?',
      subtitle: 'Pilih tingkat ketunarunguan (dB) di bawah ini!',
      child: DropdownButtonFormField<HearingLevel>(
        initialValue: cubit.state.hearingLevel,
        items: [
          for (final level in HearingLevel.values)
            DropdownMenuItem(
              value: level,
              child: Text(level.label, style: onboardingInputStyle),
            ),
        ],
        decoration: const InputDecoration(hintText: 'Pilih'),
        onChanged: cubit.hearingLevelChanged,
      ),
    );
  }
}
