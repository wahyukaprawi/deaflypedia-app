import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/services/app_info.dart';
import 'package:deaflypedia_v2/core/widgets/df_button.dart';
import 'package:deaflypedia_v2/core/widgets/df_confirm_dialog.dart';
import 'package:deaflypedia_v2/core/widgets/df_loading.dart';
import 'package:deaflypedia_v2/core/widgets/df_top_toast.dart';
import 'package:deaflypedia_v2/features/profile/presentation/bloc/profile/profile_cubit.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_form.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_header.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_skeleton.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/profile_text_styles.dart';
import 'package:deaflypedia_v2/features/profile/presentation/widgets/select_avatar_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({required this.isActive, super.key});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProfileCubit>()..load(),
      child: ProfileView(isActive: isActive, version: sl<AppInfo>().version),
    );
  }
}

class ProfileView extends StatefulWidget {
  const ProfileView({required this.isActive, required this.version, super.key});

  final bool isActive;
  final String version;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final DfTopToast _toast = DfTopToast(
    icon: AppAssets.icCircleCheck,
    iconSize: 17,
    message: 'Profil berhasil diperbaharui!',
    width: 225,
  );
  bool _loadingShown = false;

  @override
  void didUpdateWidget(covariant ProfileView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.isActive) _toast.hide();
  }

  @override
  void dispose() {
    _toast.hide();
    super.dispose();
  }

  Future<void> _confirmLogout() async {
    final confirmed = await DfConfirmDialog.show(
      context,
      const DfConfirmDialog(
        icon: AppAssets.icCircleLogout,
        title: 'Logout dari Deaflypedia',
        message: 'Dengan keluar dari aplikasi, akun Anda\nakan dihapus!',
        confirmLabel: 'Logout aplikasi',
        confirmColor: AppColors.errorSoft,
        confirmTextColor: AppColors.errorDark,
        cancelLabel: 'Kembali',
        minHeight: 355,
      ),
    );
    if (confirmed && mounted) context.read<ProfileCubit>().logout();
  }

  void _changeAvatar() {
    final cubit = context.read<ProfileCubit>();
    SelectAvatarSheet.show(
      context,
      onSelected: cubit.selectAvatar,
      currentUrl: cubit.state.profile?.avatarUrl,
    );
  }

  void _onSaveChanged(BuildContext context, ProfileState state) {
    switch (state.saveStatus) {
      case ProfileActionStatus.success:
        FocusScope.of(context).unfocus();
        _toast.show(context);
      case ProfileActionStatus.failure:
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Terjadi kesalahan!')));
      case ProfileActionStatus.idle || ProfileActionStatus.inProgress:
        break;
    }
  }

  void _onLogoutChanged(BuildContext context, ProfileState state) {
    if (state.logoutStatus == ProfileActionStatus.inProgress) {
      _loadingShown = true;
      DfLoading.show(context);
      return;
    }
    if (_loadingShown) {
      _loadingShown = false;
      Navigator.of(context, rootNavigator: true).pop();
    }
    switch (state.logoutStatus) {
      case ProfileActionStatus.success:
        context.go(AppRoutes.intro);
      case ProfileActionStatus.failure:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal logout: ${state.errorMessage}')),
        );
      case ProfileActionStatus.idle || ProfileActionStatus.inProgress:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ProfileCubit, ProfileState>(
          listenWhen: (p, c) => p.saveStatus != c.saveStatus,
          listener: _onSaveChanged,
        ),
        BlocListener<ProfileCubit, ProfileState>(
          listenWhen: (p, c) => p.logoutStatus != c.logoutStatus,
          listener: _onLogoutChanged,
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.only(left: 25, right: 25, bottom: 30),
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  buildWhen: (p, c) =>
                      p.status != c.status ||
                      p.profile?.avatarUrl != c.profile?.avatarUrl ||
                      p.canSave != c.canSave ||
                      p.saveStatus != c.saveStatus,
                  builder: (context, state) => Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          const SizedBox(height: 50),
                          _TitleBar(onLogout: _confirmLogout),
                          const SizedBox(height: 25),
                          ..._body(context, state),
                        ],
                      ),
                      if (state.status == ProfileStatus.ready)
                        _footer(context, state),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _footer(BuildContext context, ProfileState state) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Text(
            'Deaflypedia v${widget.version}',
            style: ProfileTextStyles.version,
          ),
        ),
        const SizedBox(height: 15),
        DfButton(
          label: 'Edit',
          isLoading: state.saveStatus == ProfileActionStatus.inProgress,
          onPressed: state.canSave
              ? () => context.read<ProfileCubit>().save()
              : null,
        ),
      ],
    );
  }

  List<Widget> _body(BuildContext context, ProfileState state) {
    switch (state.status) {
      case ProfileStatus.loading:
        return const [ProfileSkeleton()];
      case ProfileStatus.failure:
        return [
          const SizedBox(height: 80),
          Text(
            'Kesalahan saat mengambil data pengguna',
            textAlign: TextAlign.center,
            style: ProfileTextStyles.message,
          ),
          TextButton(
            onPressed: () => context.read<ProfileCubit>().load(),
            child: Text(
              'Coba lagi',
              style: GoogleFonts.poppins(
                color: AppColors.primary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ];
      case ProfileStatus.ready:
        return [
          ProfileHeader(
            avatarUrl: state.profile?.avatarUrl,
            onChangeAvatar: _changeAvatar,
          ),
          const SizedBox(height: 50),
          const ProfileForm(),
        ];
    }
  }
}

class _TitleBar extends StatelessWidget {
  const _TitleBar({required this.onLogout});

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: Semantics(
            header: true,
            child: Text('Profile', style: ProfileTextStyles.title),
          ),
        ),
        Positioned(
          right: 0,
          child: IconButton(
            padding: const EdgeInsets.only(top: 4),
            constraints: const BoxConstraints(),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            tooltip: 'Logout',
            onPressed: onLogout,
            icon: const Icon(
              Icons.logout_rounded,
              size: 22,
              color: AppColors.errorDark,
            ),
          ),
        ),
      ],
    );
  }
}
