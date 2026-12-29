import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/widgets/alphabet_detail_sheet.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/widgets/alphabet_grid.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AlphabetPage extends StatefulWidget {
  const AlphabetPage({super.key});

  @override
  State<AlphabetPage> createState() => _AlphabetPageState();
}

class _AlphabetPageState extends State<AlphabetPage> {
  bool _sheetOpen = false;

  Future<void> _open(String letter) async {
    if (_sheetOpen) return;
    _sheetOpen = true;
    try {
      await AlphabetDetailSheet.show(context, letter);
    } finally {
      _sheetOpen = false;
    }
  }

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
                  image: AssetImage(AppAssets.bgAlphabet),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Column(
              children: [
                const SizedBox(height: 88),
                Semantics(
                  header: true,
                  child: Text(
                    'Alphabet\nA–Z',
                    style: GoogleFonts.poppins(
                      color: AppColors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 120),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(35),
                      topRight: Radius.circular(35),
                    ),
                  ),
                  child: AlphabetGrid(onLetterTap: _open),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
