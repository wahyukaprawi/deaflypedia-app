import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/coach_mark_card.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/stats_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

abstract final class HomeCoachMark {
  static void show(BuildContext context, StatsCardKeys keys) {
    TutorialCoachMark(
      targets: [
        _target(
          id: 'stats-key',
          key: keys.card,
          title: 'Statistik Pengguna',
          desc: 'Di sini kamu bisa melihat seberapa jauh kamu sudah belajar. Ada XP, Streak, dan jumlah Isyarat yang sudah kamu pelajari. Semangat terus ya!',
          icon: AppAssets.icStatistik,
        ),
        _target(
          id: 'xp-key',
          key: keys.xp,
          title: 'XP',
          desc: 'XP adalah poin yang kamu dapatkan setiap kali belajar atau menyelesaikan latihan. Makin banyak belajar, makin banyak XP!',
          icon: AppAssets.icXp,
        ),
        _target(
          id: 'streak-key',
          key: keys.streak,
          title: 'Streak',
          desc: 'Streak adalah jumlah hari kamu belajar tanpa berhenti. Belajar setiap hari akan membuat streak-mu bertambah.',
          icon: AppAssets.icStreak,
        ),
        _target(
          id: 'isyarat-key',
          key: keys.isyarat,
          title: 'Isyarat',
          desc: 'Ini adalah jumlah isyarat atau kata yang sudah kamu pelajari. Yuk, tambah terus supaya kamu makin hebat!',
          icon: AppAssets.icIsyarat,
          nextLabel: 'Selesai',
        ),
      ],
      paddingFocus: 0,
      pulseAnimationDuration: const Duration(milliseconds: 600),
      hideSkip: true,
    ).show(context: context);
  }

  static TargetFocus _target({
    required String id,
    required GlobalKey key,
    required String title,
    required String desc,
    required String icon,
    String nextLabel = 'Lanjut',
  }) {
    return TargetFocus(
      identify: id,
      keyTarget: key,
      shape: ShapeLightFocus.RRect,
      radius: 7,
      contents: [
        TargetContent(
          align: ContentAlign.bottom,
          builder: (context, controller) => CoachMarkCard(
            title: title,
            desc: desc,
            icon: icon,
            nextLabel: nextLabel,
            onSkip: controller.skip,
            onNext: controller.next,
          ),
        ),
      ],
    );
  }
}
