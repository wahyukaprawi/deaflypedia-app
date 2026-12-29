import 'package:deaflypedia_v2/core/widgets/df_avatar.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.avatarUrl,
    required this.onChangeAvatar,
    super.key,
  });

  static const double avatarSize = 105;

  final String? avatarUrl;
  final VoidCallback onChangeAvatar;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DfAvatar(url: avatarUrl, size: avatarSize),
        const SizedBox(height: 20),
        Semantics(
          button: true,
          child: InkWell(
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            onTap: onChangeAvatar,
            child: Text('GANTI AVATAR', style: ProfileTextStyles.changeAvatar),
          ),
        ),
      ],
    );
  }
}
