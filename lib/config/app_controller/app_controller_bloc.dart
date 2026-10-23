import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_enum.dart';
import '../../core/constants/storage_key.dart';
import '../../core/funcations/preference_utils.dart';
import '../../core/repository/auth_repository.dart';
import '../../core/repository/secure_store.dart';
import '../../core/repository/version_repository.dart';

part 'app_controller_event.dart';
part 'app_controller_state.dart';

class AppControllerBloc extends Bloc<AppControllerEvent, AppControllerState> {
  AppControllerBloc(this._auth, this._prefs, this._secure, this._versions)
    : super(
        AppControllerState(
          authStatus: _auth.session == null
              ? AuthStatus.unauthenticated
              : AuthStatus.authenticated,
          userId: _auth.session?.user.id ?? '',
          themeMode:
              ThemeMode.values.asNameMap()[_prefs.getString(
                StorageKeys.themeMode,
              )] ??
              ThemeMode.system,
          hideAmounts: _secure.getBool(
            StorageKeys.hideAmounts,
            defaultValue: false,
          ),
          appLock: _secure.getBool(StorageKeys.appLock, defaultValue: true),
        ),
      ) {
    on<AppStarted>(_onStarted);
    on<AppAuthChanged>(_onAuthChanged);
    on<AppThemeModeChanged>(_onThemeMode);
    on<AppHideAmountsChanged>(_onHideAmounts);
    on<AppLockChanged>(_onAppLock);
    on<AppVersionChecked>(_onVersionChecked);
    on<AppPasswordRecoveryFinished>(
      (event, emit) =>
          emit(state.copyWith(authStatus: AuthStatus.authenticated)),
    );
  }

  final AuthRepository _auth;
  final PreferenceUtils _prefs;
  final SecureStore _secure;
  final VersionRepository _versions;
  StreamSubscription<AuthState>? _authSub;
  AppLifecycleListener? _lifecycle;

  void _onStarted(AppStarted event, Emitter<AppControllerState> emit) {
    _authSub = _auth.changes.listen((change) {
      add(AppAuthChanged(change.event, change.session?.user.id ?? ''));
    });
    // Re-check on resume so disabling a build also reaches apps left open.
    _lifecycle = AppLifecycleListener(
      onResume: () => add(const AppVersionChecked()),
    );
    add(const AppVersionChecked());
  }

  Future<void> _onVersionChecked(
    AppVersionChecked event,
    Emitter<AppControllerState> emit,
  ) async {
    emit(state.copyWith(updateRequired: await _versions.isBlocked()));
  }

  void _onAuthChanged(AppAuthChanged event, Emitter<AppControllerState> emit) {
    switch (event.event) {
      case AuthChangeEvent.passwordRecovery:
        emit(
          state.copyWith(
            authStatus: AuthStatus.passwordRecovery,
            userId: event.userId,
          ),
        );
      case AuthChangeEvent.signedOut:
        emit(
          state.copyWith(authStatus: AuthStatus.unauthenticated, userId: ''),
        );
      case AuthChangeEvent.signedIn || AuthChangeEvent.initialSession:
        if (event.userId.isEmpty) return;

        if (state.authStatus == AuthStatus.passwordRecovery) return;
        emit(
          state.copyWith(
            authStatus: AuthStatus.authenticated,
            userId: event.userId,
          ),
        );
      default:
        return;
    }
  }

  Future<void> _onThemeMode(
    AppThemeModeChanged event,
    Emitter<AppControllerState> emit,
  ) async {
    emit(state.copyWith(themeMode: event.mode));
    await _prefs.setString(StorageKeys.themeMode, event.mode.name);
  }

  Future<void> _onHideAmounts(
    AppHideAmountsChanged event,
    Emitter<AppControllerState> emit,
  ) async {
    emit(state.copyWith(hideAmounts: event.value));
    await _secure.setBool(StorageKeys.hideAmounts, event.value);
  }

  Future<void> _onAppLock(
    AppLockChanged event,
    Emitter<AppControllerState> emit,
  ) async {
    emit(state.copyWith(appLock: event.value));
    await _secure.setBool(StorageKeys.appLock, event.value);
  }

  @override
  Future<void> close() {
    _authSub?.cancel();
    _lifecycle?.dispose();
    return super.close();
  }
}
