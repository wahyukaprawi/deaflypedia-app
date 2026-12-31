import 'dart:async';

import 'package:deaflypedia_v2/core/network/network_info.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NetworkState extends Equatable {
  const NetworkState({this.isOffline = false, this.isDismissed = false});

  final bool isOffline;
  final bool isDismissed;

  bool get showNoConnection => isOffline && !isDismissed;

  @override
  List<Object?> get props => [isOffline, isDismissed];
}

class NetworkCubit extends Cubit<NetworkState> {
  NetworkCubit(this._networkInfo) : super(const NetworkState());

  final NetworkInfo _networkInfo;
  StreamSubscription<bool>? _subscription;

  void start() {
    _subscription ??= _networkInfo.watchConnection().distinct().listen(
      (isOnline) => emit(NetworkState(isOffline: !isOnline)),
    );
  }

  void dismiss() {
    if (state.isOffline) {
      emit(const NetworkState(isOffline: true, isDismissed: true));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
