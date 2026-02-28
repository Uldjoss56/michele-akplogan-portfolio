import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

final connectivityProvider =
    NotifierProvider<ConnectivityNotifier, ConnectivityState>(
      ConnectivityNotifier.new,
    );

sealed class ConnectivityState {}

class ConnectivitySuccess extends ConnectivityState {}

class ConnectivityFailure extends ConnectivityState {}

class ConnectivityLoading extends ConnectivityState {}

class ConnectivityNotifier extends Notifier<ConnectivityState> {
  @override
  ConnectivityState build() {
    _checkConnection();
    return ConnectivityLoading();
  }

  void _checkConnection() async {
    final result = await Connectivity().checkConnectivity();

    if (result.contains(ConnectivityResult.none)) {
      state = ConnectivityFailure();
    } else {
      state = ConnectivitySuccess();
    }

    Connectivity().onConnectivityChanged.listen((result) {
      if (result.contains(ConnectivityResult.none)) {
        state = ConnectivityFailure();
      } else {
        state = ConnectivitySuccess();
      }
    });
  }
}
