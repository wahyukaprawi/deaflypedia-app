import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/pages/alphabet_page.dart';
import 'package:deaflypedia_v2/features/home/presentation/bloc/beranda_cubit.dart';
import 'package:deaflypedia_v2/features/home/presentation/pages/beranda_page.dart';
import 'package:deaflypedia_v2/features/home/presentation/widgets/tab_placeholder.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/pages/leaderboard_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class HomeShellPage extends StatefulWidget {
  const HomeShellPage({super.key});

  @override
  State<HomeShellPage> createState() => _HomeShellPageState();
}

class _HomeShellPageState extends State<HomeShellPage> {
  int _index = 0;

  static const List<_NavItem> _items = [
    _NavItem('Beranda', AppAssets.icHome, 20, 22),
    _NavItem('Peringkat', AppAssets.icLeaderboard, 22, 22),
    _NavItem('Alphabet', AppAssets.icAlphabet, 20, 25),
    _NavItem('Profil', AppAssets.icProfile, 21, 24),
  ];

  @override
  Widget build(BuildContext context) {
    final labelStyle = GoogleFonts.poppins(
      fontSize: 10,
      fontWeight: FontWeight.normal,
    );

    return BlocProvider(
      create: (_) => sl<BerandaCubit>()..start(),
      child: Scaffold(
        body: IndexedStack(
          index: _index,
          children: [
            BerandaPage(isActive: _index == 0),
            const LeaderboardPage(),
            const AlphabetPage(),
            const TabPlaceholder(title: 'Profil'),
          ],
        ),
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            hoverColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: _index,
            onTap: (index) => setState(() => _index = index),
            showUnselectedLabels: true,
            elevation: 20,
            backgroundColor: AppColors.white,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.navInactive,
            selectedLabelStyle: labelStyle,
            unselectedLabelStyle: labelStyle,
            items: [
              for (final (i, item) in _items.indexed)
                BottomNavigationBarItem(
                  label: item.label,
                  icon: Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Image(
                      width: item.width,
                      height: item.height,
                      image: AssetImage(item.icon),
                      color: _index == i
                          ? AppColors.primary
                          : AppColors.navInactive,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.label, this.icon, this.width, this.height);

  final String label;
  final String icon;
  final double width;
  final double height;
}
