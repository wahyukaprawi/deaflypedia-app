import 'package:deaflypedia_v2/core/widgets/df_button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Widget wrap(Widget child) => MaterialApp(
    home: Scaffold(body: Center(child: child)),
  );

  testWidgets('onTap dipanggil saat enabled', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      wrap(
        DfButton(label: 'Mulai', onPressed: () => tapped++, showArrow: true),
      ),
    );

    await tester.tap(find.text('Mulai'));
    expect(tapped, 1);
    expect(find.byIcon(Icons.arrow_forward_ios_rounded), findsOneWidget);
  });

  testWidgets('tidak bisa ditekan saat onPressed null', (tester) async {
    await tester.pumpWidget(
      wrap(const DfButton(label: 'Selanjutnya', onPressed: null)),
    );

    await tester.tap(find.text('Selanjutnya'));
    expect(find.text('Selanjutnya'), findsOneWidget);
  });

  testWidgets('isLoading menampilkan indikator & menyembunyikan label', (
    tester,
  ) async {
    var tapped = 0;
    await tester.pumpWidget(
      wrap(
        DfButton(label: 'Simpan', onPressed: () => tapped++, isLoading: true),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Simpan'), findsNothing);
    await tester.tap(find.byType(DfButton));
    expect(tapped, 0);
  });
}
