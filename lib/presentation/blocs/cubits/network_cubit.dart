import 'dart:async';
import 'dart:io';

import 'package:carcentric/presentation/blocs/states/network_state.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NetworkStatusCubit extends Cubit<NetworkStatusState> {
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  NetworkStatusCubit() : super(const NetworkStatusState.unknown()) {
    _checkInitialStatus();

    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      (event) => _updateConnectionStatus(event.last),
    );
  }

  Future<void> _checkInitialStatus() async {
    await Future.delayed(const Duration(seconds: 3));
    final result = await _connectivity.checkConnectivity();
    _updateConnectionStatus(result.last);
  }

  /// Equivalent of the original `setState(bool value)`.
  void setStatus(bool isOnline) {
    emit(
      NetworkStatusState(
        status: isOnline ? NetworkStatus.online : NetworkStatus.offline,
      ),
    );
  }

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    if (result != ConnectivityResult.none) {
      try {
        final lookup = await InternetAddress.lookup(
          'google.com',
        ).timeout(const Duration(seconds: 2));
        final hasConnection =
            lookup.isNotEmpty && lookup[0].rawAddress.isNotEmpty;
        emit(
          NetworkStatusState(
            status: hasConnection
                ? NetworkStatus.online
                : NetworkStatus.offline,
          ),
        );
      } on SocketException {
        emit(const NetworkStatusState.offline());
      } on TimeoutException {
        emit(const NetworkStatusState.offline());
      }
    } else {
      emit(const NetworkStatusState.offline());
    }
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }
}
