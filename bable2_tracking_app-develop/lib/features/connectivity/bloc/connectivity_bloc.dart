import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'connectivity_event.dart';
part 'connectivity_state.dart';

class ConnectivityBloc extends Bloc<ConnectivityEvent, ConnectivityState> {
  ConnectivityBloc() : super(ConnectivityInitial()) {
    on<ConnectivityCheckRequested>(
      _onConnectivityCheckRequested,
      transformer: restartable(),
    );

    on<_ConnectivityOffline>(
      _onConnectivityOfflineEvent,
      transformer: sequential(),
    );

    on<_ConnectivityOnline>(
      _onConnectivityOnlineEvent,
      transformer: sequential(),
    );
  }

  late StreamSubscription<ConnectivityResult> _connectivityResultSubscription;

  @override
  Future<void> close() {
    _connectivityResultSubscription.cancel();
    return super.close();
  }

  Future<void> _onConnectivityCheckRequested(
    ConnectivityCheckRequested event,
    Emitter<ConnectivityState> emit,
  ) async {
    final result = await Connectivity().checkConnectivity();
    _onConnectivityResult(result as ConnectivityResult);
  }

  void _onConnectivityOfflineEvent(
    _ConnectivityOffline event,
    Emitter<ConnectivityState> emit,
  ) {
    emit(ConnectivityOffline());
  }

  void _onConnectivityOnlineEvent(
    _ConnectivityOnline event,
    Emitter<ConnectivityState> emit,
  ) {
    emit(ConnectivityOnline());
  }

  void _onConnectivityResult(ConnectivityResult result) {
    if (result == ConnectivityResult.none) {
      add(_ConnectivityOffline());
    } else {
      add(_ConnectivityOnline());
    }
  }
}
