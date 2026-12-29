import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/entities/leaderboard.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/bloc/leaderboard_cubit.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_row.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_skeleton.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/leaderboard_text_styles.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/widgets/podium_user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<LeaderboardCubit>()..start(),
      child: const LeaderboardView(),
    );
  }
}

class LeaderboardView extends StatelessWidget {
  const LeaderboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: MediaQuery.sizeOf(context).height * 0.45,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppAssets.bgLeaderboard),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Column(
              children: [
                const SizedBox(height: 50),
                Semantics(
                  header: true,
                  child: Text('Peringkat', style: LeaderboardTextStyles.title),
                ),
                BlocBuilder<LeaderboardCubit, LeaderboardState>(
                  builder: (context, state) => switch (state.status) {
                    LeaderboardStatus.loading => const LeaderboardSkeleton(),
                    LeaderboardStatus.failure => Center(
                      child: Text(
                        'Kesalahan memuat halaman peringkat',
                        style: LeaderboardTextStyles.message,
                      ),
                    ),
                    LeaderboardStatus.empty => Center(
                      child: Text(
                        'Tidak ditemukan pengguna',
                        style: LeaderboardTextStyles.message,
                      ),
                    ),
                    LeaderboardStatus.ready => _LeaderboardContent(
                      leaderboard: state.leaderboard!,
                    ),
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LeaderboardContent extends StatelessWidget {
  const _LeaderboardContent({required this.leaderboard});

  final Leaderboard leaderboard;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 25),
        Podium(leaderboard: leaderboard),
        const SizedBox(height: 59),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(
            left: 25,
            right: 25,
            top: 25,
            bottom: 10,
          ),
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(35),
              topRight: Radius.circular(35),
            ),
          ),
          child: Column(
            children: [
              for (final ranked in leaderboard.others)
                LeaderboardRow(ranked: ranked),
            ],
          ),
        ),
      ],
    );
  }
}
