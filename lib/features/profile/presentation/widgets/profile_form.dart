import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/profile/presentation/bloc/profile/profile_cubit.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_text_styles.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  late final ProfileCubit _cubit = context.read<ProfileCubit>();
  late final TextEditingController _name = TextEditingController(
    text: _cubit.state.username,
  );
  late final TextEditingController _age = TextEditingController(
    text: _cubit.state.ageText,
  );

  @override
  void dispose() {
    _name.dispose();
    _age.dispose();
    super.dispose();
  }

  Widget _label(String text) => Align(
    alignment: Alignment.topLeft,
    child: Text(text, style: ProfileTextStyles.label),
  );

  @override
  Widget build(BuildContext context) {
    final hearingLevel = context.select<ProfileCubit, HearingLevel?>(
      (cubit) => cubit.state.hearingLevel,
    );
    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          current.username != _name.text && previous.profile != current.profile,
      listener: (context, state) => _name.text = state.username,
      child: Column(
        children: [
          _label('Nama'),
          const SizedBox(height: 5),
          TextFormField(
            controller: _name,
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
            style: ProfileTextStyles.input,
            maxLines: 1,
            decoration: const InputDecoration(hintText: 'Nama'),
            onChanged: _cubit.usernameChanged,
          ),
          const SizedBox(height: 15),
          _label('Umur'),
          const SizedBox(height: 5),
          TextFormField(
            controller: _age,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(3),
            ],
            style: ProfileTextStyles.input,
            maxLines: 1,
            decoration: const InputDecoration(hintText: 'Umur'),
            onChanged: _cubit.ageChanged,
          ),
          const SizedBox(height: 15),
          _label('Klasifikasi'),
          const SizedBox(height: 5),
          DropdownButtonFormField<HearingLevel>(
            initialValue: hearingLevel,
            isExpanded: true,
            items: [
              for (final level in HearingLevel.values)
                DropdownMenuItem(
                  value: level,
                  child: Text(level.label, overflow: TextOverflow.ellipsis),
                ),
            ],
            style: ProfileTextStyles.input,
            decoration: const InputDecoration(hintText: 'Pilih'),
            onChanged: _cubit.hearingLevelChanged,
          ),
        ],
      ),
    );
  }
}
