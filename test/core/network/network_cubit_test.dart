import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:deaflypedia_v2/core/network/network_cubit.dart';
import 'package:deaflypedia_v2/core/network/network_info.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeNetworkInfo implements NetworkInfo {
  final StreamController<bool> controller = StreamController<bool>.broadcast();

  @override
  Stream<bool> watchConnection() => controller.stream;
}

void main() {
  late FakeNetworkInfo info;

  setUp(() => info = FakeNetworkInfo());
  tearDown(() => info.controller.close());

  blocTest<NetworkCubit, NetworkState>(
    'offline menampilkan sheet, online menyembunyikannya',
    build: () => NetworkCubit(info),
    act: (cubit) async {
      cubit.start();
      info.controller
        ..add(true)
        ..add(false);
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.showNoConnection, isTrue);
      info.controller.add(true);
    },
    expect: () => const [
      NetworkState(),
      NetworkState(isOffline: true),
      NetworkState(),
    ],
  );

  blocTest<NetworkCubit, NetworkState>(
    'OK menutup sheet dan muncul lagi saat offline berikutnya',
    build: () => NetworkCubit(info),
    act: (cubit) async {
      cubit.start();
      info.controller.add(false);
      await Future<void>.delayed(Duration.zero);
      cubit.dismiss();
      info.controller.add(false);
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.showNoConnection, isFalse);
      info.controller
        ..add(true)
        ..add(false);
    },
    expect: () => const [
      NetworkState(isOffline: true),
      NetworkState(isOffline: true, isDismissed: true),
      NetworkState(),
      NetworkState(isOffline: true),
    ],
  );

  blocTest<NetworkCubit, NetworkState>(
    'dismiss saat online tidak mengubah state',
    build: () => NetworkCubit(info),
    act: (cubit) => cubit.dismiss(),
    expect: () => const <NetworkState>[],
  );
}
