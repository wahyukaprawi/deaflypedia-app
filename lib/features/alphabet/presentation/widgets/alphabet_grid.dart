import 'package:deaflypedia_v2/features/alphabet/domain/entities/alphabet_sign.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/widgets/letter_tile.dart';
import 'package:material_ui/material_ui.dart';

class AlphabetGrid extends StatelessWidget {
  const AlphabetGrid({required this.onLetterTap, super.key});

  final ValueChanged<String> onLetterTap;

  @override
  Widget build(BuildContext context) {
    final letters = AlphabetSign.letters;
    final last = letters.last;
    return Column(
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            for (final letter in letters.take(letters.length - 1))
              LetterTile(letter: letter, onTap: () => onLetterTap(letter)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Spacer(flex: 2),
            LetterTile(letter: last, onTap: () => onLetterTap(last)),
            const Spacer(flex: 2),
          ],
        ),
      ],
    );
  }
}
