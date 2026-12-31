import 'dart:async';

import 'package:deaflypedia_v2/config/theme/app_theme.dart';
import 'package:deaflypedia_v2/core/network/network_cubit.dart';
import 'package:deaflypedia_v2/core/network/network_info.dart';
import 'package:deaflypedia_v2/core/widgets/no_connection_overlay.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class FakeNetworkInfo implements NetworkInfo {
  final StreamController<bool> controller = StreamController<bool>.broadcast();

  @override
  Stream<bool> watchConnection() => controller.stream;
}

void main() {
  const title = 'Koneksi internetmu terputus';
  late FakeNetworkInfo info;
  late NetworkCubit cubit;

  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> pump(WidgetTester tester) async {
    info = FakeNetworkInfo();
    cubit = NetworkCubit(info)..start();
    addTearDown(() async {
      await cubit.close();
      await info.controller.close();
    });
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    var taps = 0;
    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: MaterialApp(
          theme: AppTheme.light,
          builder: (context, child) => NoConnectionOverlay(child: child!),
          home: Scaffold(
            body: Center(
              child: StatefulBuilder(
                builder: (context, setState) => TextButton(
                  onPressed: () => setState(() => taps++),
                  child: Text('Halaman $taps'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> emit(WidgetTester tester, bool online) async {
    info.controller.add(online);
    await tester.pump();
    await tester.pump();
    await tester.pump(NoConnectionOverlay.duration);
  }

  testWidgets('offline memunculkan sheet, online menutupnya otomatis', (
    tester,
  ) async {
    await pump(tester);
    await emit(tester, true);
    expect(find.text(title).hitTestable(), findsNothing);

    await emit(tester, false);
    expect(find.text(title).hitTestable(), findsOneWidget);

    await tester.tap(find.text('Halaman 0'), warnIfMissed: false);
    await tester.pump();
    expect(find.text('Halaman 0'), findsOneWidget);

    await emit(tester, true);
    expect(find.text(title).hitTestable(), findsNothing);
    await tester.tap(find.text('Halaman 0'));
    await tester.pump();
    expect(find.text('Halaman 1'), findsOneWidget);
  });

  testWidgets('tombol OK menutup sheet', (tester) async {
    await pump(tester);
    await emit(tester, false);

    await tester.tap(find.text('OK'));
    await tester.pump();
    await tester.pump(NoConnectionOverlay.duration);

    expect(find.text(title).hitTestable(), findsNothing);
    expect(cubit.state.isDismissed, isTrue);
  });
}
