import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/core/util/text_format.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/category_progress.dart';
import 'package:deaflypedia_v2/features/home/presentation/bloc/beranda_cubit.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/beranda_skeleton.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/beranda_text_styles.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/bonus_toast.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/category_grid.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/category_item.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/daily_bonus_card.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/home_coach_mark.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/stats_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({required this.isActive, super.key});

  static const Duration coachMarkDelay = Duration(seconds: 3);

  final bool isActive;

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final StatsCardKeys _keys = StatsCardKeys();
  final BonusToast _toast = BonusToast();
  bool _coachMarkChecked = false;
  OverlayEntry? _tapBlocker;

  @override
  void didUpdateWidget(covariant BerandaPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive && !widget.isActive) _toast.hide();
  }

  @override
  void dispose() {
    _toast.hide();
    _removeTapBlocker();
    super.dispose();
  }

  Future<void> _checkCoachMark() async {
    if (_coachMarkChecked) return;
    _coachMarkChecked = true;

    final cubit = context.read<BerandaCubit>();
    if (!cubit.shouldShowCoachMark) return;

    _tapBlocker = OverlayEntry(
      builder: (_) => const AbsorbPointer(child: SizedBox.expand()),
    );
    Overlay.of(context, rootOverlay: true).insert(_tapBlocker!);
    await Future<void>.delayed(BerandaPage.coachMarkDelay);
    _removeTapBlocker();
    if (!mounted || _keys.card.currentContext == null) return;

    await cubit.markCoachMarkShown();
    if (mounted) HomeCoachMark.show(context, _keys);
  }

  void _removeTapBlocker() {
    _tapBlocker?.remove();
    _tapBlocker = null;
  }

  void _onCategoryTap(CategoryProgress item) {
    if (item.isLocked) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Pelajaran masih terkunci')));
      return;
    }
    context.push(AppRoutes.lessonList, extra: item.category.id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BerandaCubit, BerandaState>(
      listenWhen: (previous, current) =>
          previous.status != current.status ||
          previous.claimStatus != current.claimStatus,
      listener: (context, state) {
        if (state.status == BerandaStatus.ready) _checkCoachMark();
        if (state.claimStatus == ClaimStatus.claimed) _toast.show(context);
      },
      builder: (context, state) {
        final stats = state.stats;
        final categories = state.categories;
        if (stats == null || categories == null) {
          return const BerandaSkeleton();
        }
        if (categories.isEmpty) {
          return Center(
            child: Text(
              'Tidak ada pelajaran yang tersedia',
              style: BerandaTextStyles.empty,
            ),
          );
        }
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              children: [
                const SizedBox(height: 50),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Halo, ${capitalizeWords(stats.username)}',
                    style: BerandaTextStyles.greeting,
                  ),
                ),
                const SizedBox(height: 15),
                StatsCard(stats: stats, keys: _keys),
                const SizedBox(height: 15),
                DailyBonusCard(
                  canClaim: state.canClaimBonus,
                  onClaim: context.read<BerandaCubit>().claimDailyBonus,
                ),
                const SizedBox(height: 25),
                CategoryGrid(
                  itemCount: categories.length,
                  itemBuilder: (index) => CategoryItem(
                    item: categories[index],
                    onTap: () => _onCategoryTap(categories[index]),
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
        );
      },
    );
  }
}
