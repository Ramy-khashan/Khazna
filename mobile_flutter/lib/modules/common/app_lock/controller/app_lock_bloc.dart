import 'package:equatable/equatable.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_auth/local_auth.dart';

import '../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../core/constants/app_constant.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/translation.dart';

part 'app_lock_event.dart';
part 'app_lock_state.dart';

class AppLockBloc extends Bloc<AppLockEvent, AppLockState> {
  AppLockBloc(this._app)
    : super(AppLockState(locked: _app.state.appLock && !skipInitialLock)) {
    skipInitialLock = false;
    on<AppLockLifecycleChanged>(_onLifecycle);
    on<AppLockUnlockRequested>(_onUnlock);
  }
  static bool suspended = false;
  static bool skipInitialLock = false;
  static Future<T> whileSuspended<T>(Future<T> Function() action) async {
    suspended = true;
    try {
      return await action();
    } finally {
      suspended = false;
    }
  }

  static Future<bool> verify(String reason) => LocalAuthentication()
      .authenticate(localizedReason: reason.trans)
      .catchError((_) => false);

  final AppControllerBloc _app;
  final _auth = LocalAuthentication();
  DateTime? _backgroundedAt;

  void _onLifecycle(AppLockLifecycleChanged event, Emitter<AppLockState> emit) {
    if (state.authenticating || suspended) return;
    switch (event.lifecycle) {
      case AppLifecycleState.inactive || AppLifecycleState.hidden:
        emit(state.copyWith(covered: true));
      case AppLifecycleState.paused:
        _backgroundedAt ??= DateTime.now();
        emit(state.copyWith(covered: true));
      case AppLifecycleState.resumed:
        final away = _backgroundedAt == null
            ? Duration.zero
            : DateTime.now().difference(_backgroundedAt!);
        _backgroundedAt = null;
        final mustLock = _app.state.appLock && away > AppConstants.lockGrace;
        emit(state.copyWith(covered: false, locked: state.locked || mustLock));
        if (mustLock) add(const AppLockUnlockRequested());
      case AppLifecycleState.detached:
        break;
    }
  }

  Future<void> _onUnlock(
    AppLockUnlockRequested event,
    Emitter<AppLockState> emit,
  ) async {
    if (state.authenticating) return;
    emit(state.copyWith(authenticating: true, error: ''));
    try {
      if (!await _auth.isDeviceSupported()) {
        emit(state.copyWith(error: AppStrings.enableDeviceLock.trans));
        return;
      }
      final ok = await _auth.authenticate(
        localizedReason: AppStrings.unlockReason.trans,
        persistAcrossBackgrounding: true,
      );
      if (ok) emit(state.copyWith(locked: false));
    } on LocalAuthException catch (e) {
      emit(state.copyWith(error: e.description ?? AppStrings.authFailed.trans));
    } on PlatformException catch (e) {
      emit(state.copyWith(error: e.message ?? AppStrings.authFailed.trans));
    } finally {
      emit(state.copyWith(authenticating: false));
    }
  }
}
